const INK = "#182236";
const MUTED = "#58647a";
const ACCENT = "#5945cd";
const GRID = "#e7ebf3";
const FONT = "system-ui, sans-serif";
const grouping = new Intl.NumberFormat("en-US");

function log10(value) {
  const digits = value.toString();
  const head = digits.slice(0, 15);
  return digits.length - head.length + Math.log10(Number(head));
}

function fraction(value, top) {
  return Number((value * 1000000000000000n) / top) / 1e15;
}

function compact(value) {
  const digits = value.toString();
  if (digits.length <= 7) return grouping.format(value);
  const decimal = digits.slice(1, 4).replace(/0+$/, "");
  return `${digits[0]}${decimal ? "." + decimal : ""}e${digits.length - 1}`;
}

function linearAxis(maximum) {
  const max = maximum > 0n ? maximum : 1n;
  const target = (max + 4n) / 5n;
  const unit = 10n ** BigInt(target.toString().length - 1);
  const step = [unit, 2n * unit, 5n * unit, 10n * unit].find(value => value >= target);
  const top = ((max + step - 1n) / step) * step;
  const ticks = [];
  for (let value = 0n; value <= top; value += step) {
    ticks.push({ position: fraction(value, top), label: compact(value) });
  }
  return { ticks, position: value => fraction(value, top) };
}

function logAxis(maximum) {
  const maxExponent = Math.max(1, Math.ceil(log10(maximum)));
  const spacing = Math.max(1, Math.ceil(maxExponent / 5));
  const top = Math.ceil(maxExponent / spacing) * spacing;
  const ticks = [];
  for (let exponent = 0; exponent <= top; exponent += spacing) {
    const label = exponent < 7 ? grouping.format(10 ** exponent) : `1e${exponent}`;
    ticks.push({ position: exponent / top, label });
  }
  return { ticks, position: value => log10(value) / top };
}

function xTicks(length, maxTickCount) {
  if (length === 1) return [0];
  const count = Math.min(length - 1, maxTickCount - 1);
  return Array.from({ length: count + 1 }, (_, i) => Math.round(i * (length - 1) / count));
}

export function plotModel(result, scale, field) {
  if (result.mode === "single") {
    const row = result.rows[0];
    return {
      title: "Collatz trajectory",
      values: row.trajectory,
      maximum: row.peak,
      xTitle: "Iteration",
      xLabel: index => grouping.format(index),
      yTitle: scale === "log" ? "Value (log₁₀ scale)" : "Value",
      logarithmic: scale === "log",
      connected: true,
      context: `Start ${row.start}  |  Step limit ${grouping.format(result.limit)}`,
      scope: row.totalStopping === null
        ? `1 unobserved after ${row.steps} steps · finite computation`
        : `1 reached after ${row.steps} steps · finite computation`,
    };
  }
  const values = result.rows.map(row => row[field] === null ? null : BigInt(row[field]));
  const maximum = values.reduce((max, value) => value !== null && value > max ? value : max, 0n);
  const offset = result.last.toString().length > 6;
  const name = field === "firstDescent" ? "First descent" : "Time to 1";
  const observed = values.reduce((count, value) => count + Number(value !== null), 0);
  return {
    title: `${name} by starting integer`,
    values, maximum,
    xTitle: offset ? "Offset from first starting integer" : "Starting integer",
    xLabel: index => grouping.format(offset ? index : result.first + BigInt(index)),
    yTitle: `${name} (steps)`,
    logarithmic: false,
    connected: false,
    context: `Start ${result.first}  |  End ${result.last}  |  Step limit ${grouping.format(result.limit)}`,
    scope: `${grouping.format(observed)} of ${grouping.format(values.length)} times observed · finite computation`,
  };
}

export function drawPlot(canvas, model, { width, height, density = 1, exported = false, selected = null }) {
  canvas.width = Math.round(width * density);
  canvas.height = Math.round(height * density);
  const ctx = canvas.getContext("2d");
  ctx.scale(density, density);
  ctx.fillStyle = "#fff";
  ctx.fillRect(0, 0, width, height);
  const axis = model.logarithmic ? logAxis(model.maximum) : linearAxis(model.maximum);
  const { values } = model;
  const hasValues = values.some(value => value !== null);
  const textSize = exported ? 17 : 12;
  const left = width < 420 ? 76 : exported ? 113 : 90;
  const right = width - (width < 420 ? 23 : 34);
  const top = exported ? 116 : 14;
  const bottom = height - (exported ? 113 : 49);
  const x = index => values.length === 1 ? (left + right) / 2 : left + (right - left) * index / (values.length - 1);
  const y = value => bottom - (bottom - top) * axis.position(value);

  if (exported) {
    ctx.fillStyle = INK;
    ctx.font = `700 33px ${FONT}`;
    ctx.fillText(model.title, left, 50, right - left);
    ctx.fillStyle = MUTED;
    ctx.font = `17px ${FONT}`;
    ctx.fillText(model.context, left, 82, right - left);
    ctx.fillText(model.scope, left, height - 30, right - left);
  }

  ctx.font = `${textSize}px ${FONT}`;
  ctx.textAlign = "right";
  ctx.textBaseline = "middle";
  for (const tick of axis.ticks) {
    const tickY = bottom - (bottom - top) * tick.position;
    ctx.strokeStyle = GRID;
    ctx.beginPath();
    ctx.moveTo(left, tickY);
    ctx.lineTo(right, tickY);
    ctx.stroke();
    ctx.fillStyle = MUTED;
    ctx.fillText(tick.label, left - 9, tickY);
  }
  ctx.strokeStyle = "#c8d0df";
  ctx.beginPath();
  ctx.moveTo(left, top);
  ctx.lineTo(left, bottom);
  ctx.lineTo(right, bottom);
  ctx.stroke();

  ctx.textAlign = "center";
  for (const index of xTicks(values.length, width < 445 ? 3 : width < 640 ? 5 : 7)) {
    ctx.fillText(model.xLabel(index), x(index), bottom + 15);
  }
  ctx.font = `600 ${textSize}px ${FONT}`;
  ctx.fillText(model.xTitle, (left + right) / 2, bottom + (exported ? 49 : 36));
  ctx.save();
  ctx.translate(exported ? 31 : 13, (top + bottom) / 2);
  ctx.rotate(-Math.PI / 2);
  ctx.fillText(model.yTitle, 0, 0);
  ctx.restore();

  if (!hasValues) {
    ctx.fillText("No times observed for this metric.", (left + right) / 2, (top + bottom) / 2);
    return { left, right };
  }
  ctx.save();
  ctx.beginPath();
  ctx.rect(left - 5, top - 5, right - left + 10, bottom - top + 10);
  ctx.clip();

  if (model.connected && values.length > 1) {
    const gradient = ctx.createLinearGradient(0, top, 0, bottom);
    gradient.addColorStop(0, "#715ce435");
    gradient.addColorStop(1, "#715ce407");
    ctx.beginPath();
    ctx.moveTo(x(0), bottom);
    values.forEach((value, index) => ctx.lineTo(x(index), y(value)));
    ctx.lineTo(x(values.length - 1), bottom);
    ctx.closePath();
    ctx.fillStyle = gradient;
    ctx.fill();

    ctx.beginPath();
    ctx.moveTo(x(0), y(values[0]));
    values.slice(1).forEach((value, index) => ctx.lineTo(x(index + 1), y(value)));
    ctx.lineJoin = "round";
    ctx.lineCap = "round";
    ctx.lineWidth = exported ? 3.5 : 2;
    ctx.strokeStyle = ACCENT;
    ctx.stroke();
  } else {
    const radius = values.length <= 250 ? 2.7 : values.length <= 2000 ? 1.8 : 1.2;
    ctx.fillStyle = values.length > 1000 ? "#5945cd87" : ACCENT;
    values.forEach((value, index) => {
      if (value === null) return;
      ctx.beginPath();
      ctx.arc(x(index), y(value), radius, 0, Math.PI * 2);
      ctx.fill();
    });
  }

  if (selected !== null) {
    ctx.strokeStyle = "#9788e3";
    ctx.lineWidth = 1;
    ctx.setLineDash([4, 3]);
    ctx.beginPath();
    ctx.moveTo(x(selected), top);
    ctx.lineTo(x(selected), bottom);
    ctx.stroke();
    ctx.setLineDash([]);
    if (values[selected] !== null) {
      ctx.beginPath();
      ctx.arc(x(selected), y(values[selected]), 4.3, 0, Math.PI * 2);
      ctx.fillStyle = ACCENT;
      ctx.strokeStyle = "white";
      ctx.lineWidth = 1.5;
      ctx.fill();
      ctx.stroke();
    }
  }
  ctx.restore();
  return { left, right };
}
