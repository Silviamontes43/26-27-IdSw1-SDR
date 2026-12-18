# 🎓 Gestión de Actividades Extracurriculares — UNEATLÁNTICO

> **Ingeniería del Software I · Grupo 5**  
> Especificación técnica y modelado UML de la plataforma web para la administración del catálogo de actividades extracurriculares, evaluación del alumnado, emisión de diplomas y gestión de créditos ECTS.

<div align="center">

![Asignatura](https://img.shields.io/badge/Asignatura-Ingenier%C3%ADa%20del%20Software%20I-1f6feb?style=flat-square)
![Casos de Uso](https://img.shields.io/badge/Casos%20de%20Uso-31%20detallados-2ea043?style=flat-square)
![Modelado](https://img.shields.io/badge/Modelado-UML%20%7C%20PlantUML-6f42c1?style=flat-square)
![Estado](https://img.shields.io/badge/Estado-En%20desarrollo-d29922?style=flat-square)

<br>

[Modelo del Sistema](#-modelo-del-sistema) · [Estado del Proyecto](#-estado-del-proyecto) · [Índice de Documentación](#-índice-del-proyecto) · [Perfiles](#-perfiles-del-sistema) · [Estructura del Repositorio](#-estructura-del-repositorio)

</div>

---

## Modelo del Sistema

Vista estructural del dominio que articula las entidades principales del sistema —actividades, roles de participación, evaluaciones, diplomas y solicitudes de reconocimiento de créditos— bajo una separación estricta de perfiles (`Secretario`, `Organizador` y `Alumno`).

<div align="center">

[![Diagrama de Clases](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaClases.svg)](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaClases.svg)

**[Código fuente PlantUML (`diagramaClases.puml`)](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaClases.puml)** · **[Exportación SVG](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaClases.svg)** · **[Vista visual PNG](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaClasesVisual.png)**

</div>

---

## 📊 Estado del Proyecto

| Fase / Disciplina | Artefactos incluidos | Estado |
| :--- | :--- | :---: |
| **Disciplina de Requisitos** | Actas de sesiones de levantamiento y validación (Sesiones 1–3) | ✅ Completado |
| **Modelo del Dominio** | Clases, objetos (3), actividades, estados (3), secuencia (2) y colaboración | ✅ Completado |
| **Actores y Casos de Uso** | Identificación, priorización y especificación detallada (**31 casos de uso**) | ✅ Completado |
| **Prototipado de Casos de Uso** | Diseño de interfaces y flujos de interacción | ⌛ Pendiente |
| **Estructuración del Modelo** | Relaciones `«include»`, `«extend»` y generalización | ⌛ Pendiente |

---

## 📑 Índice del Proyecto

### 1. Disciplina de Requisitos

* **Información de reuniones**
  * 📄 [Reunión 1](https://github.com/Silviamontes43/26-27-IdSw1-SDR/tree/main/documentos/sesiones/sesion1)
  * 📄 [Reunión 2](https://github.com/Silviamontes43/26-27-IdSw1-SDR/tree/main/documentos/sesiones/sesion2)
  * 📄 [Reunión 3](https://github.com/Silviamontes43/26-27-IdSw1-SDR/tree/main/documentos/sesiones/sesion3)

### 2. Modelo del Dominio

| Artefacto UML | Código fuente (`.puml`) | Vista exportada (`.svg` / `.png`) |
| :--- | :--- | :---: |
| **Diagrama de Clases** | [`diagramaClases`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaClases.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaClases.svg) · [`PNG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaClasesVisual.png) |
| **Diagrama de Objetos 1** | [`diagramaResolucion`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaObjetosResolucion.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaObjetosResolucion.svg) |
| **Diagrama de Objetos 2** | [`diagramaActividad`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaObjetosActividad.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaObjetosAcitvidad.svg) |
| **Diagrama de Objetos 3** | [`diagramaEvaluacion`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaObjetosEvaluacion.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaObjetosEvaluacion.svg) |
| **Diagrama de Actividades** | [`diagramaActividades`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/DiagramaActividades.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaActividades.svg) |
| **Diagrama de Estados 1** | [`diagramaAcreditacion`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaEstadosAcreditacion.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaEstadosAcreditacion.svg) |
| **Diagrama de Estados 2** | [`diagramaHistorial`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaEstadoSolicitudHistorial.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaEstadosSolicitudHistorial.svg) |
| **Diagrama de Estados 3** | [`diagramaCreditos`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaEstadosSolicitudCreditos.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaEstadosSolicitudConvalidacion.svg) |
| **Diagrama de Secuencia 1** | [`diagramaSolicitud`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaSecuenciaSolicitud.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaSecuenciaSolicitud.svg) |
| **Diagrama de Secuencia 2** | [`diagramaActividades`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaSecuenciasActividades.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaSecuenciaActividades.svg) |
| **Diagrama de Colaboración** | [`diagramaColaboracion`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/diagramaColaboracion.puml) | [`SVG`](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/diagramaColaboracion.svg) |

### 3. Casos de Uso

* **Actividades de modelado**
  * ✅ [Encontrar actores y casos de uso](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/documentos/actoresYCasosDeUso/actoresYCasosDeUso.md)
  * ✅ [Priorizar casos de uso](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/documentos/actoresYCasosDeUso/priorizarCasosUso.md)
  * ✅ [Detallar casos de uso](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/documentos/actoresYCasosDeUso/detallarCasosUso/indiceDetalleCasosUso.md) — **31 casos especificados** (13 Alta · 13 Media · 5 Baja)
  * ⌛ [Prototipar casos de uso](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/documentos/actoresYCasosDeUso/prototiparCasosUso)
  * ⌛ [Estructurar el modelo de casos de uso](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/documentos/actoresYCasosDeUso/estructurarCasosUso)

---

## 👥 Perfiles del Sistema

| Perfil | Ámbito de operación |
| :--- | :--- |
| **Secretario** | Administración global del catálogo, asignación de organizadores, cierre de actas, rectificaciones excepcionales y resolución de solicitudes. |
| **Organizador** | Gestión de participantes en actividades asignadas abiertas, asignación de roles, evaluación (`APTO` / `NO_APTO`), exportación Excel e histórico de cursos anteriores. |
| **Alumno** | Consulta del historial extracurricular y balance de créditos ECTS, descarga de diplomas y presentación de solicitudes de acreditación o convalidación. |

---

## 🗂️ Estructura del Repositorio

```text
26-27-IdSw1-SDR/
├── documentos/
│   ├── sesiones/                  # Actas de reuniones de requisitos (sesiones 1–3)
│   └── actoresYCasosDeUso/
│       ├── actoresYCasosDeUso.md
│       ├── priorizarCasosUso.md
│       ├── detallarCasosUso/      # 31 especificaciones individuales + índice maestro
│       ├── prototiparCasosUso/
│       └── estructurarCasosUso/
├── modelosUML/
│   ├── *.puml                     # Diagramas del modelo del dominio
│   └── detallarCasoUso/           # Diagramas de contexto y estados por caso de uso
└── images/
    ├── *.svg / *.png              # Exportaciones gráficas del modelo del dominio
    └── detallarCasosUso/          # Exportaciones SVG de los 31 casos de uso
