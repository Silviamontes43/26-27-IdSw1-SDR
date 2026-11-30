# 🤖 Uso de la Inteligencia Artificial en el Proyecto

> **Ingeniería del Software I · Grupo 5 — UNEATLÁNTICO**  
> Documento de transparencia metodológica sobre el empleo de herramientas de Inteligencia Artificial Generativa como apoyo técnico en el modelado UML y en el desarrollo y estandarización de la documentación en formato **Markdown (`.md`)**.

---

## 🎯 Enfoque Metodológico (*Human-in-the-Loop*)

Durante todo el proyecto, la Inteligencia Artificial se ha empleado exclusivamente como **herramienta de asistencia técnica y productividad**, manteniendo el equipo de trabajo el control completo sobre el análisis, las decisiones de diseño y la validación final:

* **Análisis e interpretación de requisitos:** Realizados íntegramente por el grupo a partir de las reuniones con el cliente.
* **Apoyo técnico en UML y Markdown:** Uso de la IA para agilizar la escritura de código **PlantUML** y diseñar estructuras **Markdown** limpias, homogéneas y optimizadas para su visualización en GitHub.
* **Auditoría y validación continua:** Cada diagrama y archivo `.md` generado fue revisado, corregido y adaptado por los integrantes del equipo para asegurar su rigor técnico y académico.

---

## 🛠️ Aplicaciones Concretas en el Desarrollo

| Área de Trabajo | Cómo ayudó la herramienta | Beneficio obtenido en el proyecto |
| :--- | :--- | :--- |
| **💻 Generación de código PlantUML** | Traducción de especificaciones funcionales a sintaxis declarativa de PlantUML para los diagramas de Clases, Objetos, Estados, Secuencia, Colaboración y Actividades. | Reducción del tiempo de maquetado manual y facilidad para versionar los diagramas en texto plano dentro del repositorio. |
| **📝 Desarrollo y maquetación de formatos `.md`** | Diseño de plantillas estructurales, índices navegables, tablas comparativas, bloques de cita y jerarquías visuales en Markdown. | Documentación uniforme, legible y profesional en todo el repositorio de GitHub (`README`, actas de reuniones y especificaciones). |
| **🔗 Trazabilidad y consistencia** | Verificación cruzada de clases, atributos, métodos, enumeraciones y cardinalidades a partir del **Modelo de Clases v5.10**. | Coherencia total entre los diagramas estáticos, los diagramas dinámicos y las reglas de negocio descritas en los documentos `.md`. |
| **⚙️ Refinamiento del dominio** | Asistencia en la iteración del modelo para desacoplar `RolParticipacion`, aplicar topes por `Categoria` y depurar requisitos descartados. | Un modelo de dominio normalizado y fiel a las necesidades reales de Secretaría, Organizadores y Alumnos. |
| **🎨 Diseño visual para el cliente** | Aplicación de paletas de color por módulo funcional (`skinparam`), estados compuestos, eliminación de ruido técnico y exportación a **SVG**. | Entregables claros y atractivos, listos tanto para la evaluación académica como para su presentación al cliente. |

---

## 📄 Estandarización de los Formatos Markdown (`.md`)

La IA colaboró en la definición de una guía de estilo visual común para todos los archivos Markdown del repositorio, aplicando los siguientes recursos:

* **Índices maestros con rutas relativas:** Organización centralizada de enlaces hacia las actas (`sesiones/`), artefactos UML (`diagramas/`) y casos de uso (`actoresYCasosDeUso/`).
* **Síntesis tabular de reglas de negocio:** Conversión de especificaciones extensas en tablas estructuradas por perfil (*Secretario*, *Organizador*, *Alumno*), condiciones de validación y transiciones de estado.
* **Jerarquía visual y escaneabilidad:** Uso consistente de encabezados (`#`, `##`, `###`), citas destacadas (`>`), separadores (`---`) e indicadores visuales de estado (`✅` / `⏳`) para facilitar la lectura rápida.
* **Integración directa de código UML:** Inclusión de bloques ` ```plantuml ` listos para compilar y previsualizar junto a su explicación funcional.

---

## ✅ Proceso de Validación y Control de Calidad

Para garantizar la calidad técnica y evitar errores propios de los modelos generativos, el equipo aplicó un flujo de revisión en cuatro fases:

1. **Definición previa por el equipo:** Redacción de las actas de reunión y fijación de reglas de negocio antes de generar cualquier borrador.
2. **Prototipado rápido en PlantUML y Markdown:** Generación de una estructura base del diagrama o documento `.md` correspondiente.
3. **Auditoría técnica y documental:** Revisión de multiplicidades, relaciones UML, condiciones de guarda (`[...]`), redacción y enlaces internos del repositorio.
4. **Refinamiento visual y cierre:** Ajuste estético, comprobación del renderizado final en GitHub y subida al repositorio del grupo.