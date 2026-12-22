const main = document.querySelector("#main");
const panel = document.querySelector("#panel");
let query = "";
let openJob = null;

const esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" })[c]);
const day = (iso) => new Date(iso + "T12:00").toLocaleDateString("en-GB", { weekday: "short", day: "numeric", month: "short" });
const promised = (job) =>
  !job.promised ? '<span class="quiet">No date</span>' : job.promised <= TODAY ? '<span class="late">Today</span>' : day(job.promised);
const hours = (job) => (job.estimateHours === null ? '<span class="quiet">Not estimated</span>' : `${job.estimateHours} h`);
const parts = (job) =>
  ({ "in stock": "In stock", none: "None needed", ordered: job.partsArrive ? `Arrive ${day(job.partsArrive)}` : "Ordered, date unknown" })[job.parts];
const matches = (...texts) => texts.join(" ").toLowerCase().includes(query.toLowerCase());

function jobRows() {
  const jobs = JOBS.filter((j) => matches(j.no, j.customer, j.bicycle, j.work));
  if (!jobs.length) return `<tr><td colspan="5">No job matches “${esc(query)}”.</td></tr>`;
  return jobs.map((j) => `<tr data-job="${j.no}" class="${j.no === openJob ? "open" : ""}">
    <td><button class="tag" data-open="${j.no}" aria-label="Job ${j.no}, ${esc(j.customer)}">${j.no}</button></td>
    <td>${esc(j.customer)}<small>${esc(j.bicycle)}</small></td>
    <td>${esc(j.work)}</td><td class="num">${hours(j)}</td><td>${promised(j)}</td></tr>`).join("");
}

function customerRows() {
  const names = [...new Set(JOBS.map((j) => j.customer))].sort((a, b) => a.localeCompare(b, "de")).filter((n) => matches(n));
  if (!names.length) return `<tr><td colspan="2">No customer matches “${esc(query)}”.</td></tr>`;
  return names.map((n) => `<tr><td>${esc(n)}</td><td>${JOBS.filter((j) => j.customer === n)
    .map((j) => `<span class="tag">${j.no}</span>`).join(" ")}</td></tr>`).join("");
}

const PAGES = {
  jobs: { title: "Jobs", head: '<th>Job</th><th>Customer and bicycle</th><th>Work</th><th class="num">Estimate</th><th>Ready</th>', rows: jobRows },
  customers: { title: "Customers", head: "<th>Customer</th><th>Jobs</th>", rows: customerRows },
};
const current = () => (PAGES[location.hash.slice(1)] ? location.hash.slice(1) : "jobs");

function render() {
  const id = current();
  const page = PAGES[id];
  document.querySelectorAll("nav a").forEach((a) =>
    a.hash === "#" + id ? a.setAttribute("aria-current", "page") : a.removeAttribute("aria-current"));
  main.innerHTML = `<header><h1>${page.title}</h1><input type="search" aria-label="Search ${page.title.toLowerCase()}"
    placeholder="Search" value="${esc(query)}"></header><table><thead><tr>${page.head}</tr></thead><tbody>${page.rows()}</tbody></table>`;
}

function showJob(no) {
  openJob = no;
  const j = JOBS.find((x) => x.no === no);
  panel.hidden = !j;
  main.querySelectorAll("tr[data-job]").forEach((r) => r.classList.toggle("open", Number(r.dataset.job) === no));
  if (!j) return;
  const who = MECHANICS.find((m) => m.id === j.mechanic);
  panel.innerHTML = `<header><h2><span class="tag">${j.no}</span></h2><button class="button" data-close>Close</button></header>
    <strong>${esc(j.customer)}</strong><br>${esc(j.bicycle)}
    <dl><dt>Work</dt><dd>${esc(j.work)}</dd><dt>Estimate</dt><dd>${hours(j)}</dd><dt>Ready</dt><dd>${promised(j)}</dd>
    <dt>Parts</dt><dd>${parts(j)}</dd><dt>Planned</dt><dd>${who ? `${who.name}, ${day(j.day)}` : "Not planned"}</dd></dl>`;
  panel.querySelector("[data-close]").focus();
}

function closeJob() {
  const no = openJob;
  showJob(null);
  main.querySelector(`[data-open="${no}"]`)?.focus();
}

main.addEventListener("input", (e) => {
  query = e.target.value;
  main.querySelector("tbody").innerHTML = PAGES[current()].rows();
});
main.addEventListener("click", (e) => {
  const row = e.target.closest("[data-job]");
  if (row) showJob(Number(row.dataset.job));
});
panel.addEventListener("click", (e) => e.target.closest("[data-close]") && closeJob());
addEventListener("keydown", (e) => e.key === "Escape" && openJob && closeJob());
addEventListener("hashchange", () => { query = ""; showJob(null); render(); });
render();
