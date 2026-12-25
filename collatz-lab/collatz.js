export const DEFAULT_LIMIT = 2000;
export const MAX_LIMIT = 5000;
export const MAX_RANGE = 10000;
export const MAX_DIGITS = 60;
export const MAP_ID = "original_collatz_v1";

export function parseStart(value, label) {
  const digits = value.trim();
  if (!/^\d+$/.test(digits) || digits.length > MAX_DIGITS || BigInt(digits) < 1n) {
    throw new Error(`${label} must be a positive whole number with up to ${MAX_DIGITS} digits.`);
  }
  return BigInt(digits);
}

export function parseRequest({ mode, seed, from, to, limit }) {
  const first = parseStart(mode === "range" ? from : seed, mode === "range" ? "Start" : "Starting integer");
  const last = mode === "range" ? parseStart(to, "End") : first;
  if (last < first || last - first >= BigInt(MAX_RANGE)) {
    throw new Error(`Enter an ascending range of up to ${MAX_RANGE.toLocaleString("en-US")} integers.`);
  }
  const stepLimit = Number(limit);
  if (!/^\d+$/.test(String(limit).trim()) || stepLimit < 1 || stepLimit > MAX_LIMIT) {
    throw new Error(`Enter a step limit from 1 to ${MAX_LIMIT.toLocaleString("en-US")}.`);
  }
  return { mode, first, last, limit: stepLimit };
}

function step(n) {
  return n % 2n === 0n ? n / 2n : 3n * n + 1n;
}

export function trace(start, limit, keepTrajectory = false) {
  let value = start;
  let peak = value;
  let steps = 0;
  let firstDescent = null;
  const trajectory = keepTrajectory ? [start] : null;
  while (value !== 1n && steps < limit) {
    value = step(value);
    steps += 1;
    if (firstDescent === null && value < start) firstDescent = steps;
    if (value > peak) peak = value;
    trajectory?.push(value);
  }
  return {
    start, steps, peak, firstDescent, trajectory,
    totalStopping: value === 1n ? steps : null,
  };
}

export function run(request) {
  const { mode, first, last, limit } = request;
  const rows = [];
  let longest = null;
  let highest = null;
  let reached = 0;
  for (let start = first; start <= last; start += 1n) {
    const row = trace(start, limit, mode === "single");
    rows.push(row);
    if (highest === null || row.peak > highest.peak) highest = row;
    if (row.totalStopping !== null) {
      reached += 1;
      if (longest === null || row.totalStopping > longest.totalStopping) longest = row;
    }
  }
  return { ...request, rows, reached, longest, highest };
}

export function status(row) {
  return row.totalStopping === null ? "step_limit" : "reached_1";
}

export function csv(result) {
  const lines = [];
  if (result.mode === "single") {
    lines.push("map,starting_integer,step_limit,status,iteration,value");
    const row = result.rows[0];
    row.trajectory.forEach((value, iteration) => {
      lines.push([MAP_ID, row.start, result.limit, status(row), iteration, value].join(","));
    });
  } else {
    lines.push("map,range_start,range_end,step_limit,starting_integer,status,steps_observed,first_descent_steps,total_stopping_steps,peak_observed");
    result.rows.forEach(row => {
      lines.push([MAP_ID, result.first, result.last, result.limit, row.start, status(row), row.steps, row.firstDescent, row.totalStopping, row.peak].join(","));
    });
  }
  return lines.join("\r\n") + "\r\n";
}
