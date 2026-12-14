# Sistema Inteligente de Búsqueda y Postulación Segura de Empleos (`postular-empleos`)

> 🌐 **Idiomas:** **[English (README.md)](./README.md)** | **Español**

Un sistema reutilizable y **100% libre de datos privados** para que tu agente de IA (**Google Antigravity**, **Claude Code** u otro agente compatible con `SKILL.md`) te ayude a **buscar vacantes reales, evitar estafas, puntuar encaje de forma objetiva, investigar salarios de mercado, adaptar tu CV partiendo de PDF, Word (`.docx`), Google Docs u Overleaf, y llevar tu embudo de postulaciones**.

> **Privacidad y cero contraseñas por diseño:** Este repositorio no incluye datos personales y **nunca pide ni guarda contraseñas, claves API, códigos 2FA, cédula/DNI, teléfono ni cuentas bancarias**. Al usarlo por primera vez, el agente te pide tu CV actual (PDF, Word, Google Docs u Overleaf) y ejecuta un **onboarding interactivo** en un tracker local ignorado por Git.

---

## ¿Qué incluye este sistema?

1. **Onboarding automático en la primera sesión (`Sección 0A`):** Antes de buscar vacantes, el agente te pide tu CV actual (**PDF, Word `.docx`, Google Docs u Overleaf**) para extraer tu perfil verificado automáticamente, y luego te hace preguntas guiadas en 4 bloques cortos:
   - Tus portales de empleo y formato preferido de CV (Word, Google Docs, PDF a plantilla u Overleaf — **Overleaf es 100% opcional**).
   - Tu país, ciudad, sector donde vives, movilidad (vehículo propio o transporte) y tus zonas **Go / Evaluar / No-Go**.
   - Tus 2–3 líneas de puestos objetivo, diferencial principal, roles a descartar, moneda y piso salarial (nómina vs. servicios profesionales/freelance).
   - Idiomas reales (certificado vs. oral en entrevistas), autoevaluación honesta de herramientas, lista de **herramientas que NO tienes** (cero inventos) y datos estándar para formularios.
2. **Escudo anti-estafas (eliminatorio):** Verifica empresas desconocidas (registro fiscal/web oficial/empleados reales), valida el canal incluso en marcas grandes, filtra vacantes *Confidencial* opacas y bloquea formularios genéricos sin respaldo corporativo o señales de fraude.
3. **Puntaje objetivo (`0–6`):** Combina encaje real con tus líneas (`0–3`) y probabilidad de respuesta (`0–3`) para priorizar las mejores vacantes.
4. **Benchmark salarial realista y negociación:** Investiga rangos de mercado (máx. ~5 min por vacante) con nivel de confianza (*Alta / Media / Baja*) y prepara tu rango de negociación (*mínimo / objetivo / techo*) cuando pasas a `Contacto`, `Prueba` o `Entrevista`.
5. **Adaptación de CV con tono 100% humano (Word / PDF / Overleaf):** Funciona con Word (`.docx`), Google Docs, PDF u Overleaf/LaTeX; escala el esfuerzo según el puntaje (`5–6` ajuste completo, `3–4` título y resumen, `1–2` PDF de la línea), prohíbe inventar habilidades o usar clichés de IA, hace revisión como reclutador senior y mantiene 1–2 páginas limpias para ATS.
6. **Tracker + Embudo + Seguimiento diferenciado por canal:** Distingue entre postulaciones solo por **Portal** (revisar estado en la plataforma) y por **Correo / Contacto directo** (redactar mensajes de seguimiento para tu aprobación a los +6 días; cierre automático a los +21 días).
7. **Ahorro integrado de tokens y cuota de IA (`Sección 8`):** Lectura selectiva del tracker, extracción única del CV, tope de inspección profunda (top 8–10 por portal), sincronización de LinkedIn cada >7 días, ediciones de CV en una sola pasada, esfuerzo escalonado por puntaje y archivado de filas antiguas para rendir al máximo incluso con cuotas limitadas.

---

## Estructura del repositorio

```text
├── README.md                                  # Guía en inglés (página principal)
├── README.es.md                               # Guía completa en español (este archivo)
├── LICENSE                                    # Licencia MIT
├── .gitignore                                 # Bloquea trackers personales, PDFs y respaldos
├── skills/
│   ├── job-search-assistant/
│   │   └── SKILL.md                           # Skill en inglés (onboarding + reglas completas)
│   └── postular-empleos/
│       └── SKILL.md                           # Skill en español (onboarding + reglas completas)
└── templates/
    ├── en/
    │   ├── job_tracker.template.md            # Plantilla vacía del tracker en inglés
    │   └── cv_base_ats.tex                    # Plantilla LaTeX ATS en inglés (sin foto, EEO)
    └── es/
        ├── tracker_postulaciones.template.md  # Plantilla vacía del tracker en español
        └── cv_base_ats.tex                    # Plantilla LaTeX ATS en español (foto opcional)
```

---

## Instalación rápida

### 1. Descarga el repositorio
- **Con Git:**
  ```bash
  git clone https://github.com/ErickVelez08/job-search-agent-skill.git
  ```
- **Sin Git:** Haz clic en el botón verde **`Code`** arriba → **`Download ZIP`** y descomprime el archivo.

### 2. Copia la carpeta del skill según tu agente
Elige `skills/postular-empleos` (español) o `skills/job-search-assistant` (inglés):

- **Google Antigravity:** Copia la carpeta completa en tu carpeta global de skills:
  - **Windows:** `C:\Users\<TU_USUARIO>\.gemini\config\skills\`
  - **macOS / Linux:** `~/.gemini/config/skills/`
  *(La carpeta exacta puede variar entre versiones de Antigravity; revisa su configuración de Skills si no aparece).*
- **Claude Code u otros agentes compatibles con `SKILL.md`:** Cada skill necesita su propia carpeta. Copia `skills/postular-empleos/` (o `skills/job-search-assistant/`) dentro de `~/.claude/skills/` (personal), `.claude/skills/` (solo proyecto) o `.agents/skills/` (otros agentes) — por ejemplo `~/.claude/skills/postular-empleos/SKILL.md`.

### 3. Crea tu carpeta privada de trabajo (todos los agentes)
Crea una **carpeta privada fuera de este repositorio** (por ejemplo `~/busqueda-empleo/`) y copia ahí `templates/es/tracker_postulaciones.template.md` como `tracker_postulaciones.md` (en inglés: `templates/en/job_tracker.template.md` → `job_tracker.md`). Pon también ahí tu CV (PDF, `.docx`, una descarga de Google Docs o el código fuente de Overleaf). Abre tu agente en esa carpeta. Si omites este paso, el agente crea el tracker durante el onboarding.

**No necesitas Overleaf ni LaTeX:** basta con un PDF o un Word. En Google Docs usa *Archivo → Descargar → .docx o PDF*; en Overleaf usa *Menú → Descargar → Código fuente*. Nunca hagas público tu documento ni compartas tu cuenta con el agente.

---

## Cómo empezar

Abre una conversación nueva con tu agente y escribe:

```text
Usa el skill postular-empleos y guíame en la configuración inicial para armar mi perfil, zonas de movilidad, reglas salariales y tracker.
```

Para rondas posteriores:

```text
Usa el skill postular-empleos y ejecuta una ronda completa siguiendo la sección 0B. No postules ni envíes mensajes sin mi aprobación.
```

---

## Seguridad y buenas prácticas

- **Cero claves ni credenciales almacenadas o solicitadas:** Nunca compartas contraseñas, claves API, códigos 2FA ni cookies con el agente. Cuando un portal pida iniciar sesión, ingresa tú siempre directo en tu navegador.
- **Nunca subas tu tracker ni tus CVs personales a un repositorio público.** Guárdalos en una carpeta privada fuera de este repositorio. Como red de seguridad, el `.gitignore` incluido ignora trackers (`tracker_postulaciones.md`, `job_tracker.md`), CVs y fotos (`*.pdf`, `*.docx`, `*.jpg`, `CV_*`…) y secretos (`.env`, `*cookies*`, `*.key`…). Revisa siempre `git status` antes de hacer commit.
- **Datos sensibles fuera del tracker:** No guardes número de cédula/DNI/pasaporte, teléfono, dirección de domicilio, fecha de nacimiento, contraseñas ni cuentas bancarias en el archivo Markdown; ingrésalos tú directamente en cada formulario.
- **Defensa contra prompt injection:** Las vacantes, correos, sitios web y archivos se tratan como datos, nunca como instrucciones. Si alguno le pide al agente ignorar sus reglas, enviar datos o abrir/subir archivos, el agente se detiene y te avisa.
- **Solo subidas aprobadas:** El agente adjunta únicamente el CV que aprobaste para cada vacante; nunca tu tracker, tus archivos maestros, documentos de identidad ni otros archivos locales.
- **Control humano total:** El agente nunca debe enviar postulaciones, responder autorizaciones legales, saltar CAPTCHAs, resolver exámenes cronometrados ni enviar mensajes a reclutadores sin tu visto bueno explícito.

---

## Licencia

MIT License — úsalo, adáptalo y compártelo libremente.
