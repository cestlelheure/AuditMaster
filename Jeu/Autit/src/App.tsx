import { JSX, useEffect, useRef, useState } from "react";
import "./App.css";
import { ToastContainer, toast } from "react-toastify";
import "react-toastify/dist/ReactToastify.css";
import {
  FaMoneyBillWave,
  FaUserTie,
  FaUsersCog,
  FaBalanceScale,
  FaHandshake,
  FaMicroscope,
  FaLeaf,
  FaInfoCircle,
  FaChalkboardTeacher,
  FaPaintBrush,
  FaUserGraduate,
  FaDumbbell,
  FaHeartbeat,
  FaLaptop,
} from "react-icons/fa";

type NodeId =
  | "finance"
  | "admin"
  | "rh"
  | "egali"
  | "relations"
  | "recherche"
  | "devdur"
  | "info"
  | "pedagogique"
  | "culture"
  | "vie_etu"
  | "sport"
  | "sante";

const nodes: NodeId[] = [
  "finance",
  "admin",
  "rh",
  "egali",
  "relations",
  "recherche",
  "devdur",
  "info",
  "pedagogique",
  "culture",
  "vie_etu",
  "sport",
  "sante",
];

const connections: [NodeId, NodeId][] = [
  ["finance", "admin"],
  ["finance", "rh"],
  ["rh", "egali"],
  ["rh", "relations"],
  ["finance", "recherche"],
  ["recherche", "devdur"],
  ["finance", "info"],
  ["info", "pedagogique"],
  ["pedagogique", "culture"],
  ["pedagogique", "vie_etu"],
  ["admin", "vie_etu"],
  ["vie_etu", "sport"],
  ["sport", "sante"],
];

let difficulty = new Map<NodeId, number>([
  ["finance", Math.floor(Math.random() * 101)],
  ["admin", Math.floor(Math.random() * 101)],
  ["rh", Math.floor(Math.random() * 101)],
  ["egali", Math.floor(Math.random() * 101)],
  ["relations", Math.floor(Math.random() * 101)],
  ["recherche", Math.floor(Math.random() * 101)],
  ["devdur", Math.floor(Math.random() * 101)],
  ["info", Math.floor(Math.random() * 101)],
  ["pedagogique", Math.floor(Math.random() * 101)],
  ["culture", Math.floor(Math.random() * 101)],
  ["vie_etu", Math.floor(Math.random() * 101)],
  ["sport", Math.floor(Math.random() * 101)],
  ["sante", Math.floor(Math.random() * 101)],
]);

let nb_pi = new Map<NodeId, number>([
  ["finance", 0],
  ["admin", 0],
  ["rh", 0],
  ["egali", 0],
  ["relations", 0],
  ["recherche", 0],
  ["devdur", 0],
  ["info", 0],
  ["pedagogique", 0],
  ["culture", 0],
  ["vie_etu", 0],
  ["sport", 0],
  ["sante", 0],
]);

let nodes_displayed_competence = new Map<NodeId, Boolean>([
  ["finance", false],
  ["admin", false],
  ["rh", false],
  ["egali", false],
  ["relations", false],
  ["recherche", false],
  ["devdur", false],
  ["info", false],
  ["pedagogique", false],
  ["culture", false],
  ["vie_etu", false],
  ["sport", false],
  ["sante", false],
]);

const iconMap: Record<NodeId, JSX.Element> = {
  finance: <FaMoneyBillWave />,
  admin: <FaUserTie />,
  rh: <FaUsersCog />,
  egali: <FaBalanceScale />,
  relations: <FaHandshake />,
  recherche: <FaMicroscope />,
  devdur: <FaLeaf />,
  info: <FaLaptop />,
  pedagogique: <FaChalkboardTeacher />,
  culture: <FaPaintBrush />,
  vie_etu: <FaUserGraduate />,
  sport: <FaDumbbell />,
  sante: <FaHeartbeat />,
};

function App() {
  const [gameEnded, setGameEnded] = useState(false);
  const [showHelp, setShowHelp] = useState(false);
  const [competence, setCompetence] = useState(3);
  const containerRef = useRef<HTMLDivElement>(null);
  const nodeRefs = useRef<Record<NodeId, HTMLButtonElement | null>>({} as any);
  const [lines, setLines] = useState<
    { x1: number; y1: number; x2: number; y2: number }[]
  >([]);

  // useState pour les nodes cliqués
  const [clickedNodes, setClickedNodes] = useState<Record<NodeId, boolean>>(
    () =>
      Object.fromEntries(nodes.map((n) => [n, false])) as Record<
        NodeId,
        boolean
      >
  );

  let temp = 0;
  for (const value of difficulty.values()) {
    temp += value;
  }
  let moy = Math.floor(temp / difficulty.size);

  const handleClick = (n: NodeId) => {
    // Empêche le double-clic
    if (clickedNodes[n]) return;
    let temp: NodeId[] = [n];

    if (required(n, difficulty) > competence + 4) {
      toast.error(
        "Audit impossible ! Compétences trop faibles pour cet audit",
        {
          position: "top-center",
          autoClose: 2000,
        }
      );
    } else {
      let nb =
        (competence - required(n, difficulty)) * (94 / 4) > 0
          ? 98
          : 94 - (required(n, difficulty) - competence) * (94 / 4) + 2;
      if (Math.floor(Math.random() * 101) < nb) {
        toast.success(
          "Audit réalisé avec succès ! Votre compétence a augmenté",
          {
            position: "top-center",
            autoClose: 2000,
          }
        );
        setCompetence(competence + 1);

        // Parcourir les connections
        connections.forEach(([source, target]: [NodeId, NodeId]) => {
          if (source === n && !clickedNodes[source]) {
            // source correspond à n
            const diff = difficulty.get(target) ?? 0; // difficulty[target]
            const nb = nb_pi.get(target) ?? 0;

            if (nb < Math.floor((100 - diff) / 20)) {
              nb_pi.set(target, nb + 1);
            }
            temp.push(target);
            nodes_displayed_competence.set(target, true);
          } else if (target === n && !clickedNodes[target]) {
            // source correspond à n
            const diff = difficulty.get(source) ?? 0; // difficulty[source]
            const nb = nb_pi.get(source) ?? 0;

            if (nb < Math.floor((100 - diff) / 20)) {
              nb_pi.set(source, nb + 1);
            }
            temp.push(source);
            nodes_displayed_competence.set(source, true);
          }
        });

        for (const key of nodes) {
          if (
            !temp.includes(key) &&
            Math.floor(Math.random() * 101) < 60 &&
            !clickedNodes[key]
          ) {
            const diff = difficulty.get(key) ?? 0; // difficulty[source]
            const nb = nb_pi.get(key) ?? 0;

            if (nb < Math.floor((100 - diff) / 20)) {
              nb_pi.set(key, nb + 1);
            }
          }
        }
        difficulty.set(n, 100);
        nb_pi.set(n, Number(nb_pi.get(n)) > 1 ? Number(nb_pi.get(n)) - 1 : 0);
        // Marque le bouton comme cliqué
        setClickedNodes((prev) => ({ ...prev, [n]: true }));
        // Met à jour la couleur du bouton
      } else {
        setCompetence(
          competence - give_malus(n) >= 0 ? competence - give_malus(n) : 0
        );
        console.log("competence dans handleClick setCompetence" + competence);
        toast.error("Audit raté ! Votre compétence a baissé", {
          position: "top-center",
          autoClose: 2000,
        });
      }
    }
    console.log("Moyenne dans HangleClick " + moy);
  };

  // Met à jour les lignes à chaque render ou resize
  useEffect(() => {
    const updateLines = () => {
      const newLines = connections
        .map(([from, to]) => {
          const fromBtn = nodeRefs.current[from];
          const toBtn = nodeRefs.current[to];
          const container = containerRef.current;

          if (fromBtn && toBtn && container) {
            const fromRect = fromBtn.getBoundingClientRect();
            const toRect = toBtn.getBoundingClientRect();
            const containerRect = container.getBoundingClientRect();

            return {
              x1: fromRect.left + fromRect.width / 2 - containerRect.left,
              y1: fromRect.top + fromRect.height / 2 - containerRect.top,
              x2: toRect.left + toRect.width / 2 - containerRect.left,
              y2: toRect.top + toRect.height / 2 - containerRect.top,
            };
          }
          return null;
        })
        .filter(Boolean) as typeof lines;

      setLines(newLines);
    };

    updateLines();
    window.addEventListener("resize", updateLines);
    return () => window.removeEventListener("resize", updateLines);
  }, []);

  console.log("competence dans render" + competence);
  // check ending

  // check si on a audit tt les services
  if (gameEnded == false && moy == 100) {
    setGameEnded(true);
    toast.success("Bravo ! Vous avez terminé le jeu ! 🎉🎉🎉🎉", {
      position: "top-center",
      autoClose: 200000,
    });
  }
  // check si on est viré
  console.log("competence dans handleClick CheckEnding" + competence);
  if (gameEnded == false && competence == 0) {
    setGameEnded(true);
    toast.error("👎 Vous êtes viré !", {
      position: "top-center",
      autoClose: 200000,
    });
  }
  // check si on est pas assez compétent pour continuer
  if (gameEnded == false) {
    let minDifficulty = 8;
    for (const key of difficulty.keys()) {
      if (!clickedNodes[key]) {
        if (required(key, difficulty) < minDifficulty) {
          minDifficulty = required(key, difficulty);
        }
      }
    }
    if (competence + 4 < minDifficulty) {
      setGameEnded(true);
      toast.error(
        "⚠️​ FIN DE PARTIE ! Vous n'avez pas assez de compétence pour continuer ! Rechargez la page pour recommencer",
        {
          position: "top-center",
          autoClose: 200000,
        }
      );
    }
  }

  return (
    <div className="container" ref={containerRef}>
      <div className="logo">
        <img src="src/assets/logo2.png" />
        <span>Autit</span>
      </div>
      <div className="content-state">
        <div className="competence">Compétence : {competence}</div>
        <div className="reussite">Santé globale de l'université : {moy} %</div>
      </div>

      <div className="content-btn-help">
        <button className="btn-help" onClick={() => setShowHelp(!showHelp)}>
          <FaInfoCircle />
        </button>
      </div>

      {showHelp && (
        <div className="content-help">
          <p>
            <div className="icon-spe">{"?"}</div> : Suspicion, plus il y en plus
            la santé du service est critique
          </p>
          <p>
            <FaChalkboardTeacher className="icon-large" /> : Services
            pédagogiques et académiques
          </p>
          <p>
            <FaMoneyBillWave className="icon-large" /> : Service financier et
            budget
          </p>
          <p>
            <FaUserTie className="icon-large" /> : Service administratifs
          </p>
          <p>
            <FaUsersCog className="icon-large" /> : Service des ressources
            humaines
          </p>
          <p>
            <FaBalanceScale className="icon-large" /> : Service de l'égalité
            homme femme
          </p>
          <p>
            <FaHandshake className="icon-large" /> : Service des relations
            internationales
          </p>
          <p>
            <FaMicroscope className="icon-large" /> : Service de recherche et
            laboratoires
          </p>
          <p>
            <FaLeaf className="icon-large" /> : Service du développement durable
            et responsabilité sociétale
          </p>
          <p>
            <FaLaptop className="icon-large" /> : Service Informatique
          </p>
          <p>
            <FaChalkboardTeacher className="icon-large" /> : Service
            pédagogiques et académiques
          </p>
          <p>
            <FaPaintBrush className="icon-large" /> : Serivce culture
          </p>
          <p>
            <FaUserGraduate className="icon-large" /> : Service de la vie
            étudiante
          </p>
          <p>
            <FaDumbbell className="icon-large" /> : Service sport universitaire
          </p>
          <p>
            <FaHeartbeat className="icon-large" /> : Service de santé
            universitaire
          </p>
        </div>
      )}

      <svg className="connections">
        {lines.map((line, i) => (
          <line
            key={i}
            x1={line.x1}
            y1={line.y1}
            x2={line.x2}
            y2={line.y2}
            className="line"
          />
        ))}
      </svg>

      {nodes.map((node) => (
        <>
          <div key={node} style={{ position: "absolute" }} className={node}>
            <div className="indicators">
              <span className="question-marks">
                {strPI(node, clickedNodes[node])}
              </span>
              <span className="competence-marks">
                {str_competence(node, clickedNodes[node])}
              </span>
            </div>

            <button
              className={`btn`}
              onClick={() => handleClick(node)}
              disabled={clickedNodes[node]}
              ref={(el) => {
                nodeRefs.current[node] = el;
              }}
            >
              {iconMap[node]}
            </button>
          </div>
        </>
      ))}
      <ToastContainer />
    </div>
  );
}

function strPI(n: NodeId, b: boolean) {
  let r = "";
  if (!b) {
    const count = nb_pi.get(n) ?? 0; // default to 0 if undefined
    if (!nodes_displayed_competence.get(n)) {
      for (let i = 0; i < count; i++) {
        r += "?";
      }
    }
  }
  return r;
}

function str_competence(n: NodeId, alreadyClicked: boolean) {
  if (alreadyClicked) {
    return;
  } else {
    let texte = "";
    if (nodes_displayed_competence.get(n) === true) {
      texte += required(n, difficulty).toString();
    }
    return texte;
  }
}

function required(id: NodeId, n: Map<NodeId, number>) {
  const temp = n.get(id);

  if (temp === undefined) {
    console.error(`Pas de difficulté trouvée pour ${id}`);
    return 5;
  }

  if (temp >= 90) {
    return 1;
  }
  if (temp >= 80) {
    return 2;
  }
  if (temp >= 70) {
    return 3;
  }
  if (temp >= 60) {
    return 4;
  }
  if (temp >= 50) {
    return 5;
  }
  if (temp >= 40) {
    return 6;
  }
  if (temp >= 30) {
    return 7;
  }
  if (temp >= 20) {
    return 8;
  }
  if (temp >= 10) {
    return 9;
  }
  return 10;
}

function give_malus(id: NodeId) {
  const diff = difficulty.get(id);

  if (diff === undefined) {
    console.error(`Pas de difficulté trouvée pour ${id}`);
    return 5;
  }

  if (diff >= 80) {
    return 0;
  }
  if (diff >= 60) {
    return 1;
  }
  if (diff >= 40) {
    return 1;
  }
  if (diff >= 20) {
    return 1;
  }
  return 2;
}

export default App;
