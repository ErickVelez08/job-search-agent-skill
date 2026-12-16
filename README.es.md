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
5. **Adaptación de CV con tono 100% humano (Word / PDF / Overleaf):** Funciona con Word (`.docx`), Google Docs, PDF u Overleaf/LaTeX; escala el esfuerzo según el puntaje (`5–6` ajuste completo, `3–4` título y resumen, `1–2` PDF de la línea), prohíbe inventar habilidades o usar clichés de IA, hace revisión como reclutador senior y mantiene 1–2 páginas limpias para ATS. Solo si lo pides, también compara tu CV con tu propio perfil de LinkedIn y redacta mejoras listas para pegar en ambos.
6. **Tracker + Embudo + Seguimiento diferenciado por canal:** Distingue entre postulaciones solo por **Portal** (revisar estado en la plataforma) y por **Correo / Contacto directo** (redactar mensajes de seguimiento para tu aprobación a los +6 días; cierre automático a los +21 días).
7. **Ahorro integrado de tokens y cuota de IA (`Sección 8`):** Lectura selectiva del tracker, archivado de filas antiguas cuando el tracker supera ~40 postulaciones, extracción única del CV, tope de inspección profunda (top 8–10 por portal), modelos más ligeros para navegación rutinaria (si el agente lo permite), ediciones de CV en una sola pasada y respuestas concisas. Junto con la sincronización de LinkedIn solo cada 7 días (`Sección 0B`) y el esfuerzo de adaptación según puntaje (`Sección 5`), rinde al máximo incluso con cuotas limitadas.
8. **Postulación asistida con pausas seguras (`Sección 0B`, paso 9):** Una vez que eliges a qué vacantes postular (o pides actualizar tu CV en un portal), el agente sube tu CV aprobado y completa el envío directamente sin pedir "sí" dos veces en cada botón — pausando únicamente ante inicios de sesión, creación de cuentas, datos sensibles faltantes, preguntas nuevas/ambiguas, autorizaciones legales por empresa o CAPTCHAs — y te muestra el formulario antes de enviar si cambia la cifra salarial o aparece una declaración de elegibilidad o legal. ¿Sin navegador? Recibes el PDF adaptado y las respuestas o el correo listos para enviar. Las nuevas respuestas reutilizables y no sensibles de formularios se guardan una sola vez en tu tracker, solo con tu OK.
9. **Búsqueda ampliada y vía rápida para vacantes compartidas (`Secciones 0B` y `0C`):** Cada ronda también hace 2 a 3 búsquedas web focalizadas en páginas de empleo propias de las empresas y portales ATS (Workday, SuccessFactors, Greenhouse, Lever…), abriendo solo dominios oficiales. Comparte un enlace, publicación de LinkedIn, afiche/captura o referido de un amigo y recibes un veredicto rápido y honesto (*Encaje fuerte / Tiro largo opcional / Descartar*) sin una ronda completa, sin inventar habilidades y sin guardar datos de contacto de otras personas.

---

## Estructura del repositorio

```text
├── README.md                                  # Guía en inglés (página principal)
├── README.es.md                               # Guía completa en español (este archivo)
├── LICENSE                                    # Licencia MIT
├── .gitignore                                 # Bloquea trackers personales, PDFs y respaldos
├── Install_Windows.bat                        # Instalador en 1 clic para Windows (ventana visual WPF)
├── Install_macOS.command                      # Instalador para macOS (ventanas Finder + portapapeles)
├── install_linux.sh                           # Instalador para Linux (ventanas zenity o terminal)
├── installer/
│   └── setup_windows.ps1                      # Asistente visual nativo WPF en Windows (código abierto, offline)
├── skills/
│   ├── job-search-assistant/
│   │   ├── SKILL.md                           # Skill en inglés (reglas completas)
│   │   └── references/onboarding.md           # Onboarding inicial (se carga solo cuando hace falta)
│   └── postular-empleos/
│       ├── SKILL.md                           # Skill en español (reglas completas)
│       └── references/onboarding.md           # Onboarding inicial (se carga solo cuando hace falta)
└── templates/
    ├── en/
    │   ├── job_tracker.template.md            # Plantilla vacía del tracker en inglés
    │   └── cv_base_ats.tex                    # Plantilla LaTeX ATS en inglés (sin foto, EEO)
    └── es/
        ├── tracker_postulaciones.template.md  # Plantilla vacía del tracker en español
        └── cv_base_ats.tex                    # Plantilla LaTeX ATS en español (foto opcional)
```

---

## Instalación rápida (unos 2 minutos, sin Git ni terminal)

### Opción más fácil — Instalador por Sistema Operativo (Recomendado)
1. Descarga el ZIP de tu sistema operativo desde [**Releases**](https://github.com/ErickVelez08/job-search-agent-skill/releases/latest) (`windows.zip`, `macos.zip` o `linux.zip` — o haz clic en **`Code` → `Download ZIP`**) y **descomprímelo primero** (Windows: clic derecho → **Extraer todo**; Mac: doble clic). Los instaladores no funcionan desde dentro del ZIP.
2. Ejecuta el instalador de tu sistema:
   - **Windows:** Haz doble clic en **`Install_Windows.bat`**. Se abre una ventana bilingüe: elige idioma, tu carpeta privada, tu CV opcional en PDF/Word/LaTeX y tus agentes; luego haz clic en **`Copiar Prompt`** y **`Abrir Carpeta`**.
     *Si Windows muestra "Windows protegió tu PC", haz clic en **Más información → Ejecutar de todas formas** (el script es texto plano que puedes leer antes).*
   - **macOS:** Haz doble clic en **`Install_macOS.command`**. Usa ventanas de Finder, copia el prompt inicial al portapapeles y abre tu carpeta.
     *Si macOS dice que no se puede abrir: clic derecho sobre el archivo → **Abrir** → **Abrir**. En macOS 15 o posterior, ve a **Ajustes del Sistema → Privacidad y seguridad → Abrir igualmente**. Alternativa: abre **Terminal**, escribe `bash ` (con un espacio), arrastra el archivo a la ventana y pulsa Enter.*
   - **Linux:** Abre una terminal en la carpeta descomprimida y ejecuta `bash install_linux.sh` (ventanas gráficas `zenity` si están disponibles; si no, terminal).
3. Abre la carpeta creada en **Google Antigravity** o **Claude Code** y pega el prompt inicial.

**Qué hacen (y qué nunca hacen) los instaladores:** funcionan 100% sin internet, nunca piden contraseñas ni documentos de identidad y **nunca sobrescriben** un tracker, CV, plantilla o skill ya instalado (tu CV se copia como `nombre (2).pdf` si ya existe un archivo con ese nombre). Rechazan carpetas dentro de este repositorio descargado para que tus datos privados no terminen en GitHub.

*(¿Prefieres hacerlo manualmente? Sigue los 3 pasos de abajo).*

### Paso 1 — Descarga (Manual)
Haz clic en el botón verde **`Code`** arriba en esta página → **`Download ZIP`**. Descomprímelo (Windows: clic derecho → **Extraer todo**; Mac: doble clic). Obtendrás una carpeta llamada `job-search-agent-skill-main`.

*(¿Prefieres Git? `git clone https://github.com/ErickVelez08/job-search-agent-skill.git`)*

### Paso 2 — Crea tu carpeta privada de búsqueda
Crea una carpeta normal en **Documentos**, por ejemplo `Documentos/busqueda-empleo`. Pon dentro:
1. **La carpeta del skill:** copia `skills/postular-empleos` de la descarga (versión en inglés: `skills/job-search-assistant`).
2. **Tu CV:** **basta con un PDF o un Word (`.docx`)**; no necesitas Overleaf ni LaTeX.
   - **Google Docs:** *Archivo → Descargar → Microsoft Word (.docx)* o *PDF*.
   - **Overleaf:** *Menú → Descargar → Código fuente* y descomprímelo.
   - Nunca hagas público tu documento ni le des tu cuenta al agente.

Debe quedar así:
```text
Documentos/busqueda-empleo/
├── postular-empleos/
│   └── SKILL.md
└── Mi_CV.pdf
```
Tu tracker (`tracker_postulaciones.md`) se crea aquí durante el onboarding. Esta carpeta es privada: nunca la subas a GitHub.

### Paso 3 — Abre esa carpeta en tu agente
- **Google Antigravity:** *File → Open Folder* → elige `busqueda-empleo`.
- **Claude Code (app de escritorio):** inicia una sesión nueva y elige la carpeta `busqueda-empleo`. **Claude Code (terminal):** ejecuta `claude` dentro de esa carpeta.

Con eso basta. El primer mensaje de abajo le indica al agente dónde está el skill.

### Opcional — Instalar el skill para todos tus proyectos
Hazlo solo si quieres que tu agente encuentre el skill automáticamente en cualquier carpeta. Las carpetas de los agentes empiezan con punto (`.gemini`, `.claude`), así que suelen estar ocultas. Estos atajos las abren directamente:

| Agente | Windows: pulsa `Win + R`, pega y pulsa Enter | Mac: Finder → *Ir → Ir a la carpeta* (`⇧⌘G`) y pega |
| :--- | :--- | :--- |
| Google Antigravity | `%USERPROFILE%\.gemini\config\skills` | `~/.gemini/config/skills` |
| Claude Code | `%USERPROFILE%\.claude\skills` | `~/.claude/skills` |

Pega ahí la carpeta completa `postular-empleos` para que quede `...\skills\postular-empleos\SKILL.md` y reinicia el agente.
- **"No se encuentra la carpeta":** todavía no existe. Créala una sola vez pegando un comando:
  - Windows (PowerShell): `New-Item -ItemType Directory -Force "$HOME\.claude\skills"`
  - Mac (Terminal): `mkdir -p ~/.claude/skills`

  Para Antigravity, cambia `.claude\skills` por `.gemini\config\skills`.
- La carpeta de Antigravity puede variar entre versiones; revisa su configuración de Skills si el skill no aparece.
- Otros agentes compatibles con `SKILL.md` suelen leer `.agents/skills/<nombre-del-skill>/SKILL.md`.

---

## Cómo empezar

Abre un chat nuevo en tu carpeta `busqueda-empleo` y pega el mensaje de abajo. Cambia `Mi_CV.pdf` por el nombre de tu archivo.

```text
Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo). Ejecuta el onboarding inicial de la sección 0A. Mi CV es el archivo Mi_CV.pdf de esta carpeta. No postules a vacantes que yo no elija ni envíes mensajes sin aprobar el borrador.
```

El agente lee tu CV, te hace preguntas cortas en 4 bloques y crea tu `tracker_postulaciones.md`. Después, inicia cada nueva ronda de búsqueda con:

```text
Usa el skill postular-empleos y ejecuta una ronda completa siguiendo la sección 0B. No postules a vacantes que yo no elija ni envíes mensajes sin aprobar el borrador.
```

Opcional — mejora tu CV y tu LinkedIn juntos (primero inicia sesión tú mismo en LinkedIn en el navegador):

```text
Usa el skill postular-empleos para comparar mi CV con mi perfil de LinkedIn y sugerir mejoras listas para pegar en ambos. No edites mi perfil sin mi aprobación.
```

Evaluar una vacante concreta (enlace, publicación, captura o referido):

```text
Usa el skill postular-empleos y evalúa esta vacante siguiendo la sección 0C: <pega el enlace o adjunta la imagen>. No postules sin mi aprobación.
```

---

## Cómo actualizar a una versión nueva

Como las reglas (`SKILL.md`) y tus datos personales (`tracker_postulaciones.md` y tus CVs) viven separados, actualizar nunca borra tus postulaciones ni tu perfil:
- **Con el instalador (1 clic):** Descarga el último ZIP de tu sistema operativo desde [**Releases**](https://github.com/ErickVelez08/job-search-agent-skill/releases/latest), descomprímelo, ejecuta el asistente apuntando a tu carpeta de trabajo actual y activa **"Actualizar SKILL.md si ya estaba instalado"**. La versión anterior se respalda como `SKILL.md.bak` y tu tracker, CVs y plantillas jamás se tocan.
- **Manual (30 segundos):** Reemplaza el contenido de la carpeta del skill (`SKILL.md` y su subcarpeta `references/`) dentro de tu carpeta privada (y dentro de `~/.gemini/config/skills/` o `~/.claude/skills/` si lo instalaste globalmente).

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
