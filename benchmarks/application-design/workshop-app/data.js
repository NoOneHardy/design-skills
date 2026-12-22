// All people, companies and repairs are invented.

/** @typedef {{ id: string, name: string, days: string[], hoursPerDay: number, motorWork: boolean }} Mechanic */
/** @typedef {{ no: number, customer: string, bicycle: string, work: string, motor: boolean, estimateHours: number | null,
 *   promised: string | null, parts: "in stock" | "ordered" | "none", partsArrive: string | null,
 *   mechanic: string | null, day: string | null }} Job */

const TODAY = "2026-10-19";

/** @type {Mechanic[]} */
const MECHANICS = [
  {"id": "nora", "name": "Nora Brandt", "days": ["2026-10-19", "2026-10-20", "2026-10-21", "2026-10-22", "2026-10-23"], "hoursPerDay": 7, "motorWork": true},
  {"id": "timo", "name": "Timo Keller", "days": ["2026-10-19", "2026-10-20", "2026-10-21", "2026-10-22"], "hoursPerDay": 7, "motorWork": true},
  {"id": "elif", "name": "Elif Aydin", "days": ["2026-10-19", "2026-10-21", "2026-10-23"], "hoursPerDay": 5, "motorWork": true},
  {"id": "luca", "name": "Luca Moretti", "days": ["2026-10-20", "2026-10-21", "2026-10-22", "2026-10-23"], "hoursPerDay": 6, "motorWork": false},
];

/** @type {Job[]} */
const JOBS = [
  {"no": 2041, "customer": "Kathrin Vogel", "bicycle": "Touring e-bike, blue", "work": "Brake pads, front and rear", "motor": false, "estimateHours": 1.0, "promised": "2026-10-19", "parts": "in stock", "partsArrive": null, "mechanic": "nora", "day": "2026-10-19"},
  {"no": 2043, "customer": "Pedro Lopes", "bicycle": "Road bike, white", "work": "Creaking bottom bracket", "motor": false, "estimateHours": 2.0, "promised": "2026-10-20", "parts": "in stock", "partsArrive": null, "mechanic": "timo", "day": "2026-10-19"},
  {"no": 2044, "customer": "Annegret Schneider-Hürlimann", "bicycle": "Steel touring bike from 1961", "work": "Full overhaul", "motor": false, "estimateHours": 6.5, "promised": "2026-10-23", "parts": "in stock", "partsArrive": null, "mechanic": "nora", "day": "2026-10-20"},
  {"no": 2046, "customer": "Jonas Meier", "bicycle": "Mountain bike, black", "work": "Fork service", "motor": false, "estimateHours": 2.0, "promised": "2026-10-20", "parts": "in stock", "partsArrive": null, "mechanic": "nora", "day": "2026-10-20"},
  {"no": 2047, "customer": "Jonas Meyer", "bicycle": "Mountain bike, black", "work": "Gear adjustment", "motor": false, "estimateHours": 0.5, "promised": "2026-10-21", "parts": "in stock", "partsArrive": null, "mechanic": null, "day": null},
  {"no": 2048, "customer": "Grundschule Tannau", "bicycle": "8 children's bikes", "work": "Safety check", "motor": false, "estimateHours": 6.0, "promised": "2026-10-23", "parts": "in stock", "partsArrive": null, "mechanic": null, "day": null},
  {"no": 2049, "customer": "Mia Lang", "bicycle": "Cargo e-bike, long", "work": "Motor cuts out", "motor": true, "estimateHours": 3.0, "promised": "2026-10-21", "parts": "in stock", "partsArrive": null, "mechanic": "timo", "day": "2026-10-22"},
  {"no": 2050, "customer": "Farid Haddad", "bicycle": "City bike, green", "work": "New chain and cassette", "motor": false, "estimateHours": 1.5, "promised": "2026-10-22", "parts": "ordered", "partsArrive": "2026-10-22", "mechanic": "luca", "day": "2026-10-21"},
  {"no": 2051, "customer": "Sofie Berg", "bicycle": "Folding bike, red", "work": "Broken spokes, rear wheel", "motor": false, "estimateHours": 1.5, "promised": "2026-10-21", "parts": "in stock", "partsArrive": null, "mechanic": null, "day": null},
  {"no": 2052, "customer": "Robert Anders", "bicycle": "Trekking e-bike, gray", "work": "New display", "motor": true, "estimateHours": 1.0, "promised": "2026-10-22", "parts": "ordered", "partsArrive": "2026-10-21", "mechanic": null, "day": null},
  {"no": 2053, "customer": "Lena Fuchs", "bicycle": "Children's bike, yellow", "work": "New tire", "motor": false, "estimateHours": 0.5, "promised": "2026-10-20", "parts": "in stock", "partsArrive": null, "mechanic": "luca", "day": "2026-10-20"},
  {"no": 2054, "customer": "Hofladen Egger GmbH & Co. KG, Lieferdienst Oberland", "bicycle": "Cargo e-bike with box", "work": "Brake and motor inspection", "motor": true, "estimateHours": 4.0, "promised": "2026-10-23", "parts": "in stock", "partsArrive": null, "mechanic": null, "day": null},
  {"no": 2055, "customer": "Tomasz Nowak", "bicycle": "Road bike, red", "work": "Check after a crash", "motor": false, "estimateHours": null, "promised": "2026-10-23", "parts": "none", "partsArrive": null, "mechanic": null, "day": null},
  {"no": 2056, "customer": "Ingrid Paulsen", "bicycle": "City e-bike, silver", "work": "Battery contact", "motor": true, "estimateHours": 1.0, "promised": null, "parts": "ordered", "partsArrive": null, "mechanic": null, "day": null},
  {"no": 2057, "customer": "Ben Winter", "bicycle": "Trekking bike, green", "work": "Hub service", "motor": false, "estimateHours": 2.0, "promised": "2026-10-23", "parts": "in stock", "partsArrive": null, "mechanic": "timo", "day": "2026-10-21"},
  {"no": 2058, "customer": "Claudia Reimers", "bicycle": "City e-bike, black", "work": "Two new tires", "motor": false, "estimateHours": 1.0, "promised": "2026-10-21", "parts": "in stock", "partsArrive": null, "mechanic": "elif", "day": "2026-10-21"},
];
