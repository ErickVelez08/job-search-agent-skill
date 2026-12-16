# Onboarding del skill `postular-empleos` (Sección 0A)

> Se carga desde `SKILL.md` solo en la primera configuración o cuando el tracker tiene campos `PENDIENTE`. Las reglas de seguridad de la Sección 0 de `SKILL.md` siguen aplicando.

## 0A. Onboarding Obligatorio (Primera Vez o Perfil Incompleto)

Antes de buscar vacantes o adaptar CVs, verifica si existe el archivo `tracker_postulaciones.md` del usuario y si sus secciones `3.0` (Datos para formularios) y `3.1` (Perfil verificado) están completas.

**Si NO existe el tracker o contiene campos `PENDIENTE` críticos, detén la búsqueda y guía al usuario en un onboarding interactivo dividido en 4 bloques cortos** (puedes hacer 1 o 2 bloques por turno para no abrumarlo):

### Bloque 1 — CV actual, portales y seguridad
1. **Tu CV actual (en cualquier formato):** Pide al usuario que comparta o indique la ruta de su CV actual — **PDF, Word (`.docx`), Google Docs, Overleaf (`.tex`) o texto**.
   - **Cómo leer cada formato:**
     - **PDF o Word (`.docx`):** leer la ruta del archivo local que indique el usuario. Si el PDF está escaneado (solo imagen) o no se puede extraer el texto, pedir al usuario que pegue el texto.
     - **Google Docs:** pedir al usuario que lo descargue (*Archivo → Descargar → Microsoft Word (.docx) o PDF*) o que pegue el texto. Nunca pedirle que haga público el documento ni que dé acceso a su cuenta de Google.
     - **Overleaf:** los proyectos son privados y requieren iniciar sesión, así que pedir al usuario que descargue el código fuente (*Menú → Descargar → Código fuente*) o que pegue el contenido del `.tex`.
   - **Extraer y confirmar:** Precargar la sección `3.1` (Base de verdad del perfil) a partir del CV para que el usuario no tenga que volver a escribir todo su historial, y mostrarle un resumen breve para que lo confirme o corrija antes de guardarlo (cero inventos). Aplicar la regla de minimización de datos de la sección 0.
   - **No exigir Overleaf:** Pregunta cómo prefiere generar sus CVs adaptados: editando una copia de su **Word (`.docx`) / Google Docs**, compilando en **Overleaf/LaTeX** (con opción de migrar su PDF/Word a la plantilla ATS: `templates/cv_base_ats.tex` en su carpeta de trabajo, o `templates/es/cv_base_ats.tex` en el repositorio descargado), o exportando un PDF limpio desde Markdown/HTML. LaTeX nunca es obligatorio. Nunca sobrescribir su archivo maestro original.
2. **Portales de empleo** que usas o quieres monitorear (ej. LinkedIn Jobs, Bumeran/Multitrabajos, Computrabajo, Get on Board, InfoJobs, OCC, Indeed).
3. **Tu perfil de LinkedIn** (URL pública opcional para mantener sincronizados proyectos y certificaciones).
4. **Regla de cero contraseñas:** Aclara explícitamente al usuario que **nunca debe compartir contraseñas, claves API, códigos 2FA, cédula/DNI ni datos bancarios** — cuando un portal requiera iniciar sesión, el usuario siempre inicia sesión por su cuenta directo en el navegador.

### Bloque 2 — Ubicación, movilidad y sectores donde trabajar
5. **País, ciudad y barrio/sector exacto donde vives.**
6. **Movilidad:** ¿tienes vehículo propio, moto o transporte público? ¿Aceptas zonas lejanas solo si la empresa ofrece transporte/recorrido institucional?
7. **Zonas viables:** define con el usuario sus 3 listas:
   - **Zonas Go:** sectores donde puede ir presencial sin problema + remoto.
   - **Zonas Evaluar:** zonas intermedias (por ejemplo, aceptables solo si es híbrido ≤ 2 días/semana).
   - **Zonas No-Go:** sectores demasiado lejanos u otras ciudades sin traslado/recorrido.

### Bloque 3 — Objetivo profesional, líneas y salario
8. **Tus 2 o 3 líneas de puestos objetivo** (ej. A: Automatización/IA, B: Datos/BI, C: Operaciones/Finanzas) y tu **diferencial principal** en 1 frase.
9. **Roles o áreas que quieres descartar** automáticamente (ej. ventas por comisión, call center, pasantías, áreas ajenas a tu carrera).
10. **Moneda y piso salarial eliminatorio:**
   - Salario bruto mensual mínimo en **nómina** (sin incluir beneficios de ley extra).
   - Si aceptas **servicios profesionales / freelance (facturando)**, definir el multiplicador que compense beneficios de ley y seguridad social (recomendado: `piso nómina × 1,25 a 1,30`).
   - ¿Aceptas contrato temporal/eventual o solo indefinido?
11. **Años de experiencia relevante** (para fijar el tope máximo de años exigidos como excluyente) y si existe alguna **empresa que deba evitarse o bajarse de prioridad**.

### Bloque 4 — Perfil real (Cero Inventos) y datos para formularios
12. **Idiomas:** idioma nativo, otros idiomas (nivel certificado vs nivel oral real en entrevistas/llamadas) y qué nivel marcar en formularios (`Básico / Intermedio / Avanzado`).
13. **Autoevaluación real de herramientas clave** (Básico / Intermedio / Avanzado) y **lista de herramientas que NO tienes** (para no declararlas jamás).
14. **Datos rápidos para formularios** (recordando NO guardar nunca cédula/DNI, teléfono, contraseñas ni cuentas bancarias en el tracker):
    - Disponibilidad para empezar (inmediata / días de preaviso).
    - Política sobre salario actual (recomendado: dejar vacío o *"Prefiero no indicarlo"* para no anclar negociaciones a la baja).
    - Registro fiscal activo para facturar (RUC/RFC/CUIT/etc.), si aplica.
    - Disponibilidad para viajar (Sí/Ocasional/No) y tipo de licencia de conducir.
    - Títulos universitarios/posgrado y estado de registro oficial.
    - Frase estándar, profesional y honesta sobre el motivo de salida de tu empleo anterior.
    - Política para la **casilla genérica de privacidad/tratamiento de datos** del portal (ej. *"Aceptar automáticamente en portales verificados"* o *"Preguntarme cada vez"*); la aceptación automática cubre solo el tratamiento de datos para el proceso de selección, nunca marketing ni cesión a terceros. Las declaraciones juradas, buró de crédito y verificaciones de antecedentes siempre pausan.

**Al terminar el onboarding:** crea (o actualiza) `tracker_postulaciones.md` a partir de la plantilla `templates/es/tracker_postulaciones.template.md` del repositorio descargado (el instalador ya deja una copia vacía en la carpeta de trabajo; si no hay ninguna de las dos no está disponible, recrear la misma estructura de secciones: `0`, `1`, `2.1–2.5`, `3.0–3.2`, `4`) con todos los datos confirmados (0 campos `PENDIENTE`), en una carpeta local privada, y pasa a la **Sección 0B**.
