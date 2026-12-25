import { DEFAULT_LIMIT, csv, parseRequest } from "./collatz.js";
import { drawPlot, plotModel } from "./plot.js";

const get = id => document.getElementById(id);
const form = get("experiment-form");
const chart = get("plot");
const readout = get("point-readout");
const rangeMetric = get("range-metric");
const statusLine = get("run-status");
const errorMessage = get("input-error");
const groups = new Intl.NumberFormat("en-US");
const format = value => groups.format(value);
const PAGE_SIZE = 15;
const targets = ["experiments", "ai-ml", "methods"];
const exampleButtons = document.querySelectorAll("[data-example]");
let result;
let page = 0;
let selected = null;
let model;
let plotBounds;
let busy = false;

function node(tag, text, className) {
  const element = document.createElement(tag);
  if (text !== null) element.textContent = text;
  if (className) element.className = className;
  return element;
}

function sectionFromHash() {
  const candidate = location.hash.slice(1);
  const section = targets.includes(candidate) ? candidate : "experiments";
  for (const id of targets) get(id).hidden = id !== section;
  document.querySelectorAll("nav a").forEach(link => {
    if (link.hash === "#" + section) link.setAttribute("aria-current", "page");
    else link.removeAttribute("aria-current");
  });
  if (section === "experiments") renderPlot();
}

window.addEventListener("hashchange", () => {
  sectionFromHash();
  window.scrollTo(0, 0);
});
sectionFromHash();

function currentMode() {
  return form.elements.mode.value;
}

function showInputMode() {
  const range = currentMode() === "range";
  get("single-fields").hidden = range;
  get("range-fields").hidden = !range;
  errorMessage.hidden = true;
}

function setBusy(value) {
  busy = value;
  get("run-button").disabled = value;
  get("run-button").textContent = value ? "Running…" : "Run experiment";
  exampleButtons.forEach(button => { button.disabled = value; });
  get("results").setAttribute("aria-busy", String(value));
}

function startRun() {
  if (busy) return;
  let request;
  try {
    request = parseRequest({
      mode: currentMode(),
      seed: get("seed").value,
      from: get("range-start").value,
      to: get("range-end").value,
      limit: get("limit").value,
    });
    errorMessage.hidden = true;
  } catch (error) {
    errorMessage.textContent = error.message;
    errorMessage.hidden = false;
    return;
  }

  setBusy(true);
  statusLine.classList.remove("success");
  statusLine.textContent = "Calculating…";

  let worker;
  function failed(message) {
    worker?.terminate();
    setBusy(false);
    statusLine.textContent = result ? "Showing the previous run" : "Run unavailable";
    errorMessage.textContent = message;
    errorMessage.hidden = false;
  }

  try {
    worker = new Worker(new URL("./worker.js", import.meta.url), { type: "module" });
    worker.onmessage = ({ data }) => {
      if (data.error) {
        failed(data.error);
        return;
      }
      worker.terminate();
      setBusy(false);
      result = data.result;
      page = 0;
      renderResult();
    };
    worker.onerror = event => {
      event.preventDefault();
      failed("The calculation could not start. Reload the lab and try again.");
    };
    worker.postMessage(request);
  } catch {
    failed("This browser could not start the calculation.");
  }
}

function showMetric(label, value, detail) {
  const card = node("dl", null, "metric card");
  card.append(node("dt", label));
  card.append(node("dd", value, value.length > 10 ? "value tight" : "value"));
  card.append(node("dd", detail, "detail"));
  get("metrics").append(card);
}

function renderMetrics() {
  get("metrics").replaceChildren();
  if (result.mode === "single") {
    const row = result.rows[0];
    showMetric("Time to 1", row.totalStopping === null ? "Unobserved" : format(row.totalStopping), row.totalStopping === null ? `Within ${format(result.limit)} steps` : "Total stopping time (steps)");
    const descent = row.start === 1n ? "N/A" : row.firstDescent === null ? "Unobserved" : format(row.firstDescent);
    showMetric("First descent", descent, row.start === 1n ? "Starts at 1" : "Steps to fall below the start");
    showMetric("Observed peak", format(row.peak), "Highest value seen");
    return;
  }
  showMetric("Reached 1", format(result.reached), `of ${format(result.rows.length)} starting integers`);
  showMetric("Longest time to 1", result.longest ? format(result.longest.totalStopping) : "Unobserved", result.longest ? `Steps from n = ${format(result.longest.start)}` : "Within the step limit");
  showMetric("Highest observed peak", format(result.highest.peak), `From n = ${format(result.highest.start)}`);
}

function tableCell(row, text, className) {
  const cell = node("td", text, className);
  row.append(cell);
  return cell;
}

function renderTable() {
  const table = get("data-table");
  const single = result.mode === "single";
  const headers = single ? ["Iteration", "Value", "Parity"] : ["Start", "First descent", "Time to 1", "Observed peak", "Status"];
  const head = node("tr", null);
  for (const header of headers) {
    const cell = node("th", header);
    cell.scope = "col";
    head.append(cell);
  }
  table.tHead.replaceChildren(head);

  const entries = single ? result.rows[0].trajectory : result.rows;
  const start = PAGE_SIZE * page;
  const end = Math.min(entries.length, start + PAGE_SIZE);
  const body = document.createDocumentFragment();
  entries.slice(start, end).forEach((entry, index) => {
    const row = node("tr", null);
    if (single) {
      tableCell(row, format(start + index));
      tableCell(row, format(entry));
      tableCell(row, entry % 2n === 0n ? "Even" : "Odd");
    } else {
      const cell = tableCell(row, null);
      const show = node("button", format(entry.start), "seed-button");
      show.type = "button";
      show.dataset.seed = entry.start.toString();
      show.setAttribute("aria-label", `View trajectory for ${entry.start}`);
      cell.append(show);
      tableCell(row, entry.firstDescent === null ? (entry.start === 1n ? "N/A" : "—") : format(entry.firstDescent));
      tableCell(row, entry.totalStopping === null ? "—" : format(entry.totalStopping));
      tableCell(row, format(entry.peak));
      tableCell(row, entry.totalStopping === null ? "Step limit" : "Reached 1", entry.totalStopping === null ? "capped" : "");
    }
    body.append(row);
  });
  table.tBodies[0].replaceChildren(body);
  get("page-info").textContent = `${format(start + 1)}–${format(end)} of ${format(entries.length)} rows`;
  get("page-back").disabled = start === 0;
  get("page-next").disabled = end >= entries.length;
}

function chartDescription() {
  selected = null;
  model = plotModel(result, document.querySelector("input[name='scale']:checked").value, rangeMetric.value);
  const scope = result.mode === "single"
    ? `Start n = ${format(result.first)}`
    : `Starts ${format(result.first)}–${format(result.last)} inclusive`;
  get("chart-title").textContent = model.title;
  get("chart-subtitle").textContent = `${scope} · ${format(result.limit)}-step limit`;
  readout.textContent = "";
  chart.setAttribute("aria-label", `${model.title}. ${scope}.`);
  get("chart-note").textContent = result.mode === "single"
    ? "Hover over the plot or use the arrow keys to inspect exact values."
    : "Unobserved times are omitted. Hover or use the arrow keys to inspect each start.";
  renderPlot();
  preparePlotDownload();
}

function renderPlot() {
  if (!model || chart.clientWidth === 0) return;
  plotBounds = drawPlot(chart, model, {
    width: chart.clientWidth,
    height: chart.clientHeight,
    density: Math.min(window.devicePixelRatio || 1, 3),
    selected,
  });
}

function renderResult() {
  const single = result.mode === "single";
  const capped = result.rows.length - result.reached;
  statusLine.classList.toggle("success", capped === 0);
  statusLine.textContent = single
    ? (capped ? "Step limit reached" : "Reached 1")
    : (capped ? `${format(capped)} at step limit` : "All starts reached 1");
  get("scale-options").hidden = !single;
  get("metric-options").hidden = single;
  get("table-title").textContent = single ? "Trajectory data" : "Range results";
  get("table-description").textContent = single
    ? "Exact values for every observed step."
    : "Select a starting integer to inspect its trajectory. A dash marks an unobserved time.";
  renderMetrics();
  chartDescription();
  renderTable();
  setDownload(get("csv-export"), new Blob([csv(result)], { type: "text/csv;charset=utf-8" }), fileStem() + ".csv");
}

function inspect(index, keyboard = false) {
  if (index === selected) return;
  selected = index;
  readout.setAttribute("aria-live", keyboard ? "polite" : "off");
  if (index === null) {
    readout.textContent = "";
  } else if (result.mode === "single") {
    readout.textContent = `Step ${format(index)} · ${format(model.values[index])}`;
  } else {
    const value = model.values[index];
    const start = result.rows[index].start;
    let detail = value === null ? "Unobserved" : `${format(value)} steps`;
    if (start === 1n && rangeMetric.value === "firstDescent") detail = "Not applicable";
    readout.textContent = `n = ${format(start)} · ${detail}`;
  }
  renderPlot();
}

function setDownload(link, blob, filename) {
  if (link.hasAttribute("href")) URL.revokeObjectURL(link.href);
  if (!blob) {
    link.removeAttribute("href");
    link.removeAttribute("download");
    link.setAttribute("aria-disabled", "true");
    return;
  }
  link.href = URL.createObjectURL(blob);
  link.download = filename;
  link.removeAttribute("aria-disabled");
}

function preparePlotDownload() {
  const link = get("plot-export");
  setDownload(link, null);
  const drawing = model;
  const target = document.createElement("canvas");
  const suffix = result.mode === "single"
    ? (drawing.logarithmic ? "-trajectory-log" : "-trajectory")
    : (rangeMetric.value === "firstDescent" ? "-first-descent" : "-time-to-1");
  const filename = fileStem() + suffix + ".png";
  drawPlot(target, drawing, { width: 1400, height: 780, exported: true });
  target.toBlob(blob => {
    if (model === drawing && blob) setDownload(link, blob, filename);
  }, "image/png");
}

function fileStem() {
  return result.mode === "single" ? `collatz-${result.first}` : `collatz-${result.first}-to-${result.last}`;
}

function chooseExample(kind) {
  const range = kind === "range";
  form.querySelector(`input[name="mode"][value="${range ? "range" : "single"}"]`).checked = true;
  showInputMode();
  if (range) {
    get("range-start").value = "1";
    get("range-end").value = "1000";
  } else {
    get("seed").value = kind;
  }
  get("limit").value = DEFAULT_LIMIT;
  startRun();
}

form.addEventListener("submit", event => {
  event.preventDefault();
  startRun();
});
form.querySelectorAll("input[name='mode']").forEach(input => input.addEventListener("change", showInputMode));
document.querySelectorAll("input[name='scale']").forEach(input => input.addEventListener("change", chartDescription));
rangeMetric.addEventListener("change", chartDescription);
exampleButtons.forEach(button => button.addEventListener("click", () => chooseExample(button.dataset.example)));
get("page-back").addEventListener("click", () => { page -= 1; renderTable(); });
get("page-next").addEventListener("click", () => { page += 1; renderTable(); });

get("data-table").addEventListener("click", event => {
  const button = event.target.closest("[data-seed]");
  if (!button || busy) return;
  form.querySelector("input[name='mode'][value='single']").checked = true;
  showInputMode();
  get("seed").value = button.dataset.seed;
  get("limit").value = result.limit;
  startRun();
  get("chart-title").scrollIntoView({ block: "center" });
  chart.focus({ preventScroll: true });
});

chart.addEventListener("pointermove", event => {
  if (!model || !plotBounds) return;
  const offset = event.clientX - chart.getBoundingClientRect().left;
  const { left, right } = plotBounds;
  if (offset < left - 4 || offset > right + 4) {
    inspect(null);
    return;
  }
  const fraction = Math.max(0, Math.min(1, (offset - left) / (right - left)));
  inspect(Math.round(fraction * (model.values.length - 1)));
});
chart.addEventListener("pointerleave", () => inspect(null));
chart.addEventListener("blur", () => inspect(null));
chart.addEventListener("keydown", event => {
  if (!model || !["ArrowLeft", "ArrowRight", "Home", "End"].includes(event.key)) return;
  event.preventDefault();
  const last = model.values.length - 1;
  if (event.key === "Home") inspect(0, true);
  if (event.key === "End") inspect(last, true);
  if (event.key === "ArrowLeft") inspect(Math.max(0, (selected ?? 0) - 1), true);
  if (event.key === "ArrowRight") inspect(Math.min(last, (selected ?? -1) + 1), true);
});

new ResizeObserver(renderPlot).observe(chart);
startRun();
