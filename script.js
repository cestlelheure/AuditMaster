// Audit of Legends - Prototype
// Core game state and logic

/**
 * Data models
 */
const SUBJECTS = [
  {
    id: "it-security",
    title: "Sécurité des SI",
    objectives: [
      "Gestion des accès étudiants et personnel",
      "Mises à jour et correctifs",
      "Procédures de sauvegarde"
    ],
    truthPool: [
      { key: "access_policy", text: "La politique d'accès n'est pas formalisée.", truth: true },
      { key: "patch_delay", text: "Les mises à jour ont 30 jours de retard.", truth: false },
      { key: "backup_test", text: "Les restaurations ne sont testées qu'une fois par an.", truth: true },
      { key: "mfa_all", text: "La MFA est activée pour tous.", truth: false }
    ]
  },
  {
    id: "procurement",
    title: "Achats et marchés",
    objectives: [
      "Respect des seuils et mise en concurrence",
      "Traçabilité des validations",
      "Séparation des tâches"
    ],
    truthPool: [
      { key: "thresholds", text: "Des achats fractionnés évitent les seuils.", truth: true },
      { key: "signoff", text: "Tous les bons sont validés par deux personnes.", truth: false },
      { key: "vendor_list", text: "La liste des fournisseurs n'est pas à jour.", truth: true }
    ]
  },
  {
    id: "research-grants",
    title: "Subventions de recherche",
    objectives: [
      "Utilisation conforme des fonds",
      "Justificatifs complets",
      "Respect des échéances de reporting"
    ],
    truthPool: [
      { key: "late_reports", text: "Plusieurs rapports trimestriels sont en retard.", truth: true },
      { key: "travel_policy", text: "Les voyages sont toujours pré-approuvés.", truth: false },
      { key: "receipts", text: "Des reçus manquent pour certaines dépenses.", truth: true }
    ]
  }
];

const EMPLOYEE_TEMPLATES = [
  { id: "alice", name: "Alice Benali", role: "Responsable IT", behavior: "coopératif" },
  { id: "marc", name: "Marc Dubois", role: "Agent achats", behavior: "méfiant" },
  { id: "sofia", name: "Sofia Karim", role: "Chercheuse", behavior: "contradictoire" }
];

/**
 * Utility functions
 */
const randInt = (min, max) => Math.floor(Math.random() * (max - min + 1)) + min;
const choice = arr => arr[randInt(0, arr.length - 1)];

function clamp(value, min, max) {
  return Math.max(min, Math.min(max, value));
}

/**
 * Game state
 */
const GameState = {
  phase: "preparation",
  subject: null,
  employees: [],
  timeLimit: 14, // number of actions available
  timeRemaining: 14,
  notes: [], // {key, text, truth?: boolean | undefined, verified?: boolean}
  selectedEmployeeId: null,
  difficulty: "normal"
};

/**
 * Employees with trust and reliability traits
 */
function generateEmployees(subject) {
  // Clone templates and attach trust and reliability tendencies depending on behavior
  return EMPLOYEE_TEMPLATES.map(t => {
    const baseTrust = t.behavior === "coopératif" ? 60 : t.behavior === "méfiant" ? 35 : 45;
    const reliabilityBias = t.behavior === "contradictoire" ? 0.5 : t.behavior === "méfiant" ? 0.7 : 0.85;
    return {
      ...t,
      trust: baseTrust, // 0..100
      reliabilityBias, // multiplier toward truth likelihood
      interacted: 0,
      revealedKeys: new Set()
    };
  });
}

/**
 * Dialogue generation depending on employee trust and subject
 */
function getDialogueChoices(employee, subject) {
  const polite = {
    label: "Approche empathique (écoute active)",
    effect: +8,
    time: 1,
    type: "rapport"
  };
  const direct = {
    label: "Question directe sur un contrôle clé",
    effect: employee.behavior === "méfiant" ? -6 : +3,
    time: 1,
    type: "focus"
  };
  const challenge = {
    label: "Remettre en question une incohérence",
    effect: employee.behavior === "coopératif" ? +2 : -10,
    time: 1,
    type: "challenge"
  };
  const smalltalk = {
    label: "Briser la glace (small talk)",
    effect: +5,
    time: 1,
    type: "smalltalk"
  };
  const verify = {
    label: "Demander des preuves / échantillons",
    effect: +0,
    time: 2,
    type: "evidence"
  };
  return [polite, direct, challenge, smalltalk, verify];
}

function infoFromEmployee(employee, subject, focusType) {
  // Higher trust increases chance of getting a new piece of info and of it being true
  const pool = subject.truthPool;
  // Select a piece not yet revealed by this employee if possible
  const unseen = pool.filter(p => !employee.revealedKeys.has(p.key));
  const candidate = unseen.length > 0 ? choice(unseen) : choice(pool);
  const trustFactor = employee.trust / 100;
  let truthChance = candidate.truth ? 0.6 : 0.4; // base uncertainty
  truthChance = truthChance * (0.7 + trustFactor * 0.6) * employee.reliabilityBias;
  if (focusType === "evidence") truthChance += 0.15; // asking for samples tends to improve truth odds
  truthChance = clamp(truthChance, 0.05, 0.95);

  const deliveredTruth = Math.random() < truthChance ? candidate.truth : !candidate.truth;
  const textVariant = deliveredTruth ? candidate.text : distortText(candidate.text);

  employee.revealedKeys.add(candidate.key);
  return { key: candidate.key, text: textVariant, truth: deliveredTruth };
}

function distortText(text) {
  // Minimal distortion to simulate inaccuracies
  const tweaks = [
    s => s.replace(/(toujours|tous|jamais|aucun|100%)/gi, "souvent"),
    s => s.replace(/(pas|non)/gi, "peu"),
    s => s + " (à vérifier)"
  ];
  return choice(tweaks)(text);
}

/**
 * DOM helpers
 */
const qs = sel => document.querySelector(sel);
const qsa = sel => Array.from(document.querySelectorAll(sel));
function el(tag, attrs = {}, children = []) {
  const e = document.createElement(tag);
  Object.entries(attrs).forEach(([k, v]) => {
    if (k === "class") e.className = v;
    else if (k === "dataset") Object.entries(v).forEach(([dk, dv]) => e.dataset[dk] = dv);
    else if (k.startsWith("on") && typeof v === "function") e.addEventListener(k.substring(2), v);
    else e.setAttribute(k, v);
  });
  children.forEach(c => e.append(c));
  return e;
}

/**
 * Rendering
 */
function renderStart() {
  const subjectSelect = qs('#subject');
  subjectSelect.innerHTML = '';
  SUBJECTS.forEach(s => subjectSelect.append(el('option', { value: s.id }, [s.title])));
  qs('#randomize-subject').addEventListener('click', () => {
    const s = choice(SUBJECTS);
    subjectSelect.value = s.id;
  });
  qs('#start-btn').addEventListener('click', () => {
    const subjectId = subjectSelect.value || choice(SUBJECTS).id;
    const difficulty = qs('#difficulty').value;
    startGame(subjectId, difficulty);
  });
}

function startGame(subjectId, difficulty) {
  GameState.phase = 'realisation';
  GameState.subject = SUBJECTS.find(s => s.id === subjectId) || choice(SUBJECTS);
  GameState.difficulty = difficulty;
  const baseTime = 14;
  GameState.timeLimit = difficulty === 'easy' ? baseTime + 4 : difficulty === 'hard' ? baseTime - 4 : baseTime;
  GameState.timeRemaining = GameState.timeLimit;
  GameState.employees = generateEmployees(GameState.subject);
  GameState.notes = [];
  GameState.selectedEmployeeId = GameState.employees[0].id;
  switchScreen('screen-start', 'screen-play');
  renderHUD();
  renderEmployees();
  selectEmployee(GameState.selectedEmployeeId);
  renderObjectives();
}

function renderHUD() {
  qs('#hud-subject').textContent = GameState.subject.title;
  qs('#time-remaining').textContent = `${GameState.timeRemaining}/${GameState.timeLimit}`;
  const pct = (GameState.timeRemaining / GameState.timeLimit) * 100;
  qs('#time-meter').style.width = pct + '%';
}

function renderEmployees() {
  const ul = qs('#employee-list');
  ul.innerHTML = '';
  GameState.employees.forEach(emp => {
    const li = el('li', { dataset: { id: emp.id } }, [
      el('span', { class: 'name' }, [emp.name]),
      el('span', { class: 'role' }, [emp.role]),
      el('div', { class: 'meter small' }, [el('div', { class: 'meter-fill', style: `width:${emp.trust}%` })])
    ]);
    li.addEventListener('click', () => selectEmployee(emp.id));
    if (GameState.selectedEmployeeId === emp.id) li.classList.add('active');
    ul.append(li);
  });
}

function behaviorBadgeClass(behavior) {
  if (behavior === 'méfiant') return 'badge suspicious';
  if (behavior === 'contradictoire') return 'badge neutral';
  return 'badge';
}

function selectEmployee(id) {
  GameState.selectedEmployeeId = id;
  qsa('#employee-list li').forEach(li => li.classList.toggle('active', li.dataset.id === id));
  const emp = GameState.employees.find(e => e.id === id);
  qs('#npc-name').textContent = emp.name;
  qs('#npc-role').textContent = emp.role;
  const badge = qs('#npc-behavior');
  badge.textContent = emp.behavior;
  badge.className = behaviorBadgeClass(emp.behavior);
  qs('#trust-meter').style.width = emp.trust + '%';
  const log = qs('#dialogue-log');
  log.innerHTML = '';
  log.append(el('p', { class: 'sys' }, ["Vous engagez la discussion avec ", emp.name, "."]));
  renderChoices();
}

function renderChoices() {
  const emp = currentEmployee();
  const area = qs('#choices');
  area.innerHTML = '';
  const options = getDialogueChoices(emp, GameState.subject);
  options.forEach(opt => {
    const btn = el('button', {}, [opt.label + ` (−${opt.time} action${opt.time>1?'s':''})`]);
    btn.addEventListener('click', () => onChoice(opt));
    area.append(btn);
  });
  qs('#verify-btn').onclick = () => verifyNote();
  qs('#end-btn').onclick = () => endAudit();
}

function currentEmployee() {
  return GameState.employees.find(e => e.id === GameState.selectedEmployeeId);
}

function spendTime(amount) {
  GameState.timeRemaining = clamp(GameState.timeRemaining - amount, 0, GameState.timeLimit);
  renderHUD();
  if (GameState.timeRemaining <= 0) {
    endAudit();
  }
}

function onChoice(opt) {
  if (GameState.timeRemaining <= 0) return;
  const emp = currentEmployee();
  emp.trust = clamp(emp.trust + opt.effect + randInt(-2, 2), 0, 100);
  emp.interacted++;
  qs('#trust-meter').style.width = emp.trust + '%';
  appendLog(`Choix: ${opt.label}`);

  // Chance to reveal info increases with trust
  const baseChance = 0.35 + (emp.trust / 100) * 0.4;
  const willReveal = Math.random() < baseChance || opt.type === 'evidence';
  if (willReveal) {
    const info = infoFromEmployee(emp, GameState.subject, opt.type);
    GameState.notes.push({ key: info.key, text: info.text, truth: info.truth, verified: false });
    appendLog(`${emp.name}: "${info.text}"`);
    renderNotes();
  } else {
    appendLog(`${emp.name} reste vague. Il faudra gagner plus de confiance.`);
  }

  spendTime(opt.time);
  renderEmployees();
}

function appendLog(text) {
  const log = qs('#dialogue-log');
  log.append(el('p', {}, [text]));
  log.scrollTop = log.scrollHeight;
}

function renderNotes() {
  const box = qs('#notes');
  if (GameState.notes.length === 0) {
    box.textContent = "Aucune note pour l'instant.";
    return;
  }
  box.innerHTML = GameState.notes.map(n => `- ${n.text} ${n.verified ? '✔️' : ''}`).join('\n');
}

function verifyNote() {
  if (GameState.timeRemaining <= 0) return;
  if (GameState.notes.length === 0) return appendLog("Aucune information à vérifier.");
  // Choose a random unverified note
  const candidates = GameState.notes.filter(n => !n.verified);
  if (candidates.length === 0) return appendLog("Toutes les notes sont déjà vérifiées.");
  spendTime(2);
  const target = choice(candidates);
  target.verified = true;
  appendLog(`Vous vérifiez: "${target.text}" → ${target.truth ? 'Confirmé' : 'Infondé'}`);
  renderNotes();
}

function renderObjectives() {
  const ul = qs('#objective-list');
  ul.innerHTML = '';
  GameState.subject.objectives.forEach(obj => {
    ul.append(el('li', {}, [obj]));
  });
}

function endAudit() {
  // Generate report strictly from notes
  const subject = GameState.subject;
  const verified = GameState.notes.filter(n => n.verified);
  const unverified = GameState.notes.filter(n => !n.verified);
  const truths = verified.filter(n => n.truth).length + unverified.filter(n => n.truth).length * 0.5;
  const falses = verified.filter(n => !n.truth).length + unverified.filter(n => !n.truth).length * 0.5;
  const accuracyScore = Math.max(0, Math.round(100 * (truths / Math.max(1, truths + falses))));

  const recommendations = deriveRecommendations(subject, GameState.notes);
  const quality = evaluateReportQuality(accuracyScore, recommendations.length, verified.length);

  // Render
  qs('#report-subject').textContent = `Sujet: ${subject.title}`;
  const content = [
    `Résumé des constats (basés sur vos échanges):`,
    ...GameState.notes.map(n => `• ${n.text} ${n.verified ? '(vérifié)' : '(non vérifié)'}`),
    '',
    `Recommandations proposées:`,
    ...recommendations.map(r => `- ${r}`)
  ].join('\n');
  qs('#report-content').textContent = content;

  const evalDiv = qs('#evaluation');
  evalDiv.className = 'evaluation ' + (quality.pass ? 'success' : 'fail');
  evalDiv.textContent = `Comité: ${quality.message} (Précision: ${accuracyScore}%, Vérifications: ${verified.length})`;

  switchScreen('screen-play', 'screen-report');
}

function deriveRecommendations(subject, notes) {
  const recs = [];
  const has = key => notes.some(n => n.key === key && n.truth);
  if (subject.id === 'it-security') {
    if (has('access_policy')) recs.push("Formaliser et communiquer la politique d'accès.");
    if (has('backup_test')) recs.push("Augmenter la fréquence des tests de restauration.");
    if (has('mfa_all') === false) recs.push("Déployer l'authentification multi-facteurs pour les comptes sensibles.");
  } else if (subject.id === 'procurement') {
    if (has('thresholds')) recs.push("Mettre en place un contrôle anti-fractionnement.");
    if (has('vendor_list')) recs.push("Actualiser et gouverner la liste des fournisseurs.");
  } else if (subject.id === 'research-grants') {
    if (has('late_reports')) recs.push("Renforcer le suivi des échéances de reporting.");
    if (has('receipts')) recs.push("Exiger des reçus pour toutes dépenses > seuil.");
  }
  if (recs.length === 0) recs.push("Collecter davantage de preuves et clarifier les constats.");
  return recs;
}

function evaluateReportQuality(accuracy, numRecs, numVerified) {
  let score = accuracy;
  score += Math.min(20, numVerified * 6);
  score += Math.min(15, numRecs * 5);
  const pass = score >= 70;
  const message = pass ?
    "Rapport jugé exploitable avec recommandations pertinentes." :
    "Rapport insuffisant: précisions et vérifications manquent.";
  return { pass, message, score };
}

function switchScreen(fromId, toId) {
  qs('#' + fromId).classList.remove('active');
  qs('#' + toId).classList.add('active');
}

function exportReport() {
  const subject = qs('#report-subject').textContent;
  const content = qs('#report-content').textContent;
  const evaluation = qs('#evaluation').textContent;
  const blob = new Blob([subject + '\n\n' + content + '\n\n' + evaluation], { type: 'text/plain;charset=utf-8' });
  const url = URL.createObjectURL(blob);
  const a = el('a', { href: url, download: 'rapport-audit.txt' });
  document.body.appendChild(a);
  a.click();
  document.body.removeChild(a);
  URL.revokeObjectURL(url);
}

function restart() {
  GameState.phase = 'preparation';
  GameState.subject = null;
  GameState.employees = [];
  GameState.notes = [];
  switchScreen('screen-report', 'screen-start');
  renderStart();
}

function bindReportActions() {
  qs('#export-btn').addEventListener('click', exportReport);
  qs('#restart-btn').addEventListener('click', restart);
}

// Init
window.addEventListener('DOMContentLoaded', () => {
  renderStart();
  bindReportActions();
});


