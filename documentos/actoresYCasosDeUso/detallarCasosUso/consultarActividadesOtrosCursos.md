# 🕰️ Especificación de Caso de Uso: consultarActividadesOtrosCursos()
---

## 1. Contexto del Estado del Sistema

El *Diagrama de Contexto* muestra la transición de alto nivel provocada por el caso de uso consultarActividadesOtrosCursos(). El sistema parte del estado *INICIO_ABIERTO* (o *ACTIVIDADES_ASIGNADAS_ABIERTO) del organizador y transiciona a *ACTIVIDADES_HISTORICAS_ABIERTO**, permitiendo revisar en modo de solo lectura las actividades gestionadas en cursos académicos anteriores.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoConsultarActividadesOtrosCursos.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoConsultarActividadesOtrosCursos.puml)|
|:-:|

</div>

---

## 2. Especificación Detallada: consultarActividadesOtrosCursos()

A continuación se detalla el contrato funcional y las restricciones de solo lectura necesarias para consultar el histórico de actividades asignadas en la plataforma de *Actividades Extracurriculares (UNEATLÁNTICO)*.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| *Caso de Uso* | consultarActividadesOtrosCursos() |
| *Actor Principal* | *Organizador* |
| *Prioridad* | Baja (Could Have) |
| *Propósito* | Permitir al organizador consultar, filtrar por curso académico y revisar en modo estrictamente de solo lectura las actividades extracurriculares que tuvo asignadas en cursos anteriores junto con sus listados de participantes y evaluaciones finales. |
| *Precondiciones* | • El usuario está autenticado con el perfil exclusivo Organizador.<br>• El sistema se encuentra en el estado INICIO_ABIERTO o ACTIVIDADES_ASIGNADAS_ABIERTO. |
| *Postcondiciones* | • El sistema muestra el listado de actividades de cursos académicos pasados asignadas al organizador en modo de solo lectura.<br>• El sistema transiciona al estado ACTIVIDADES_HISTORICAS_ABIERTO. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (Happy Path)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| *1* | El *organizador* solicita consultar sus actividades de cursos académicos anteriores. |
| *2* | El *sistema* recupera las actividades históricas vinculadas al organizador pertenecientes a cursos distintos al curso académico vigente. |
| *3* | El *organizador* selecciona opcionalmente un curso académico específico para filtrar el listado. |
| *4* | El *sistema* presenta las actividades coincidentes junto con sus roles, participantes y resultados finales en modo de solo lectura. |
| *5* | El caso de uso finaliza y el *sistema* transiciona al estado ACTIVIDADES_HISTORICAS_ABIERTO. |

#### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| *FA-01* | *Paso 2 o 3* (Sin actividades en cursos anteriores) | Si el organizador no tuvo actividades asignadas en cursos pasados (o en el curso filtrado), el *sistema* muestra un aviso informativo y finaliza en ACTIVIDADES_HISTORICAS_ABIERTO. |

---

## 3. Requisitos No Funcionales

Para garantizar la integridad histórica de ediciones pasadas, el caso de uso consultarActividadesOtrosCursos() está sujeto a los siguientes criterios de calidad:

- *🔒 Modo estrictamente de solo lectura ($100\%$):* Ninguna actividad perteneciente a cursos anteriores permite altas, bajas, cambios de rol ni modificaciones de evaluación desde el perfil Organizador.
- *⚡ Tiempo de respuesta (menor de 1 s):* La consulta y filtrado por curso académico debe resolverse en menos de un segundo.

---

## 4. Diagrama de Estados Detallado (consultarActividadesOtrosCursos())

El siguiente diagrama modela la lógica interna completa del caso de uso, diferenciando la consulta histórica de actividades pasadas (*verde) de la consulta sin registros previos (azul*).

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/diagramaEstadosConsultarActividadesOtrosCursos.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/estadosConsultarActividadesOtrosCursos.puml)|
|:-:|

</div>
