import { run } from "./collatz.js";

self.onmessage = ({ data }) => {
  try {
    self.postMessage({ result: run(data) });
  } catch {
    self.postMessage({ error: "The experiment could not finish. Try a smaller range or step limit." });
  }
};
