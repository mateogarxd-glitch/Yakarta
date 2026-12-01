const preguntas = [
  {
    id: "p1",
    enunciado: "1. ¿En qué isla de Indonesia se encuentra ubicada Yakarta?",
    opciones: ["Sumatra", "Java", "Borneo (Kalimantán)"],
    correcta: 1
  },
  {
    id: "p2",
    enunciado: "2. ¿Cuál es la moneda oficial utilizada en Yakarta e Indonesia?",
    opciones: ["Ringgit malasio", "Baht tailandés", "Rupia indonesia (IDR)"],
    correcta: 2
  },
  {
    id: "p3",
    enunciado: "3. ¿Cuál es el huso horario oficial de Yakarta?",
    opciones: ["UTC+07:00 (WIB)", "UTC+08:00 (WITA)", "UTC+09:00 (WIT)"],
    correcta: 0
  },
  {
    id: "p4",
    enunciado: "4. ¿Cuál es el dominio de nivel superior geográfico (ccTLD) de Indonesia?",
    opciones: [".in", ".id", ".jk"],
    correcta: 1
  },
  {
    id: "p5",
    enunciado: "5. ¿Cómo se llama la plaza histórica ubicada en el barrio antiguo de Kota Tua en Yakarta?",
    opciones: ["Plaza Fatahillah", "Plaza Merdeka", "Plaza Thamrin"],
    correcta: 0
  }
];

const renderizarCuestionario = () => {
  const form = document.getElementById("quiz-form");
  if (!form) return;

  const fragmento = document.createDocumentFragment();

  preguntas.forEach(({ id, enunciado, opciones }) => {
    const bloque = document.createElement("div");
    bloque.className = "pregunta-bloque";

    const titulo = document.createElement("p");
    titulo.className = "pregunta-titulo";
    titulo.textContent = enunciado;
    bloque.appendChild(titulo);

    opciones.forEach((textoOpcion, idx) => {
      const label = document.createElement("label");
      label.className = "opcion-item";

      const input = document.createElement("input");
      input.type = "radio";
      input.name = id;
      input.value = String(idx);

      const span = document.createElement("span");
      span.textContent = textoOpcion;

      label.append(input, span);
      bloque.appendChild(label);
    });

    fragmento.appendChild(bloque);
  });

  const boton = document.createElement("button");
  boton.type = "submit";
  boton.className = "btn-evaluar";
  boton.textContent = "Calcular puntaje";
  fragmento.appendChild(boton);

  form.appendChild(fragmento);

  form.addEventListener("submit", (evento) => {
    evento.preventDefault();

    let aciertos = 0;
    let sinResponder = 0;

    preguntas.forEach(({ id, correcta }) => {
      const seleccionada = form.querySelector(`input[name="${id}"]:checked`);
      if (!seleccionada) {
        sinResponder += 1;
        return;
      }
      if (Number(seleccionada.value) === correcta) {
        aciertos += 1;
      }
    });

    const salida = document.getElementById("quiz-resultado");
    if (!salida) return;

    const porcentaje = Math.round((aciertos / preguntas.length) * 100);
    const avisoPendientes = sinResponder > 0
      ? ` (Nota: dejaste ${sinResponder} pregunta(s) sin responder).`
      : "";

    salida.textContent = `Obtuviste ${aciertos} de ${preguntas.length} respuestas correctas (${porcentaje}%).${avisoPendientes}`;
    salida.classList.remove("oculto");
  });
};

document.addEventListener("DOMContentLoaded", renderizarCuestionario);
