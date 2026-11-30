# Estructura del Modelo de Casos de Uso

## 1. Identificación de Funcionalidad Compartida (Generalización)

Para reducir la redundancia en el modelo, se identifican las acciones comunes compartidas por varios casos de uso y se factorizan mediante relaciones de **generalización**. Una generalización de un caso de uso hijo **A** a un caso de uso padre **B** indica que una instancia de **A** incluye el comportamiento especificado por **B**.

### 1.1. Clasificación: Casos de Uso Abstractos vs. Concretos

* **Casos de Uso Abstractos (`«abstract»`):** No son iniciados directamente por ningún actor ni se instancian por sí mismos; existen únicamente para ser reutilizados por otros casos de uso.
  * **`CUA-01: «abstract» Consultar catálogo de actividades`**: Encapsula la lógica común de búsqueda, filtrado por curso/categoría y visualización de fichas de actividades.
  * **`CUA-02: «abstract» Tramitar solicitud`**: Encapsula el flujo común de validación de requisitos previos, presentación de resumen, confirmación de envío y registro de una `Solicitud` en estado `PENDIENTE`.
  * **`CUA-03: «abstract» Gestionar actividad`**: Encapsula la lógica común de carga de datos de una actividad, validación de campos y actualización de su estado en el catálogo.

* **Casos de Uso Concretos:** Son iniciados directamente por un actor (`Usuario`, `Secretario`, `Organizador` o `Alumno`) y sus instancias constituyen una secuencia completa de acciones realizadas por el sistema (`CU-01` a `CU-19`).

### 1.2. Tabla de Relaciones de Generalización

| Caso de Uso Especializado (Hijo — Concreto) | Relación | Caso de Uso General (Padre — Abstracto) | Comportamiento Compartido Heredado |
| :--- | :---: | :--- | :--- |
| `CU-08: Consultar actividades y expedientes` | Generaliza (`--|>`) | `CUA-01: «abstract» Consultar catálogo de actividades` | Búsqueda, filtrado y visualización de actividades del catálogo. |
| `CU-15: Consultar actividades de otros cursos` | Generaliza (`--|>`) | `CUA-01: «abstract» Consultar catálogo de actividades` | Búsqueda y visualización de actividades (restringida a cursos anteriores en modo solo lectura). |
| `CU-18: Solicitar acreditación de historial` | Generaliza (`--|>`) | `CUA-02: «abstract» Tramitar solicitud` | Verificación de precondiciones, resumen de méritos, confirmación y registro en estado `PENDIENTE`. |
| `CU-19: Solicitar convalidación de optativa` | Generaliza (`--|>`) | `CUA-02: «abstract» Tramitar solicitud` | Verificación de precondiciones ($\ge 6.0$ ECTS validables), resumen, confirmación y registro en estado `PENDIENTE`. |
| `CU-04: Editar o eliminar actividad` | Generaliza (`--|>`) | `CUA-03: «abstract» Gestionar actividad` | Validación de integridad y modificación de datos sobre actividades abiertas. |
| `CU-07: Modificar actividad cerrada` | Generaliza (`--|>`) | `CUA-03: «abstract» Gestionar actividad` | Validación y actualización administrativa excepcional sobre actividades con `cerrada == true`. |

*(Nota: De forma análoga, a nivel de actores existe una generalización desde los actores concretos `Secretario`, `Organizador` y `Alumno` hacia el actor abstracto `Usuario`, heredando `CU-01: Iniciar sesión` y `CU-02: Cerrar sesión`.)*

---

## 2. Identificación de Funcionalidad Opcional y Adicional (`«include»` y `«extend»`)

Tanto la inclusión como la extensión añaden comportamiento a la descripción original de un caso de uso destino en una posición concreta denominada **punto de extensión**.

### 2.1. Relaciones de Inclusión (`«include»`)

Proveen una extensión **explícita e incondicional** al caso de uso base. Siempre que se ejecuta el caso de uso origen, se ejecuta el caso de uso incluido en el punto de extensión indicado.

| Caso de Uso Base (Origen) | Relación | Caso de Uso Incluido (Destino) | Punto de Extensión en el Caso de Uso Base |
| :--- | :---: | :--- | :--- |
| `CU-10: Añadir miembro a actividad` | `«include»` | `CU-12: Asignar rol de participación` | **PE-10.1:** Al introducir los datos del nuevo miembro, para fijar su rol y calcular `creditosAsignados`. |
| `CU-09: Resolver solicitud` | `«include»` | `CU-16: Consultar historial extracurricular` | **PE-09.1:** Al consultar el detalle de la solicitud pendiente, para verificar los créditos validables del alumno antes de resolver. |

### 2.2. Relaciones de Extensión (`«extend»`)

Una relación de extensión desde un caso de uso **A** (extensor) a un caso de uso **B** (destino/base) indica que una instancia de **B** **puede** incluir el comportamiento de **A** si se cumple la **condición de extensión** en el **punto de extensión** correspondiente.

| Caso de Uso Extensor (A) | Relación | Caso de Uso Destino / Base (B) | Condición de Extensión | Punto de Extensión en B |
| :--- | :---: | :--- | :--- | :--- |
| `CU-05: Asignar organizador` | `«extend»` | `CU-03: Crear actividad` | El `Secretario` solicita asignar un responsable inmediatamente tras el alta. | **PE-03.1:** Tras presentar la ficha de la nueva actividad creada. |
| `CU-07: Modificar actividad cerrada` | `«extend»` | `CU-04: Editar o eliminar actividad` | La actividad seleccionada tiene `cerrada == true` y el `Secretario` solicita corrección excepcional. | **PE-04.1:** Al seleccionar una actividad del catálogo para su edición. |
| `CU-12: Asignar rol de participación` | `«extend»` | `CU-11: Editar o eliminar miembro` | La modificación solicitada por el `Organizador` implica cambiar el `RolParticipacion`. | **PE-11.1:** Durante la edición de los datos de inscripción del miembro. |
| `CU-17: Descargar diploma` | `«extend»` | `CU-16: Consultar historial extracurricular` | La `Participacion` seleccionada se encuentra en estado `APTO`. | **PE-16.1:** Al visualizar el listado de participaciones en el historial. |
| `CU-18: Solicitar acreditación de historial` | `«extend»` | `CU-16: Consultar historial extracurricular` | El `Alumno` posee créditos acumulados ($> 0$ ECTS). | **PE-16.2:** Al visualizar el desglose de créditos disponibles. |
| `CU-19: Solicitar convalidación de optativa` | `«extend»` | `CU-16: Consultar historial extracurricular` | El `Alumno` dispone de al menos $6.0$ ECTS validables tras aplicar topes por `Categoria`. | **PE-16.2:** Al visualizar el desglose de créditos disponibles. |

---

## 3. Diagrama de Estructuración del Modelo de Casos de Uso (Mermaid)

```mermaid
flowchart TB
    %% Casos de Uso Abstractos
    CUA01(["«abstract»<br/>CUA-01: Consultar catálogo de actividades"])
    CUA02(["«abstract»<br/>CUA-02: Tramitar solicitud"])
    CUA03(["«abstract»<br/>CUA-03: Gestionar actividad"])

    %% Casos de Uso Concretos
    CU03(["CU-03: Crear actividad"])
    CU04(["CU-04: Editar o eliminar actividad"])
    CU05(["CU-05: Asignar organizador"])
    CU07(["CU-07: Modificar actividad cerrada"])
    CU08(["CU-08: Consultar actividades y expedientes"])
    CU09(["CU-09: Resolver solicitud"])
    CU10(["CU-10: Añadir miembro a actividad"])
    CU11(["CU-11: Editar o eliminar miembro"])
    CU12(["CU-12: Asignar rol de participación"])
    CU15(["CU-15: Consultar actividades otros cursos"])
    CU16(["CU-16: Consultar historial extracurricular"])
    CU17(["CU-17: Descargar diploma"])
    CU18(["CU-18: Solicitar acreditación de historial"])
    CU19(["CU-19: Solicitar convalidación de optativa"])

    %% Relaciones de Generalización (Concreto --> Abstracto)
    CU08 -->|"Generalización"| CUA01
    CU15 -->|"Generalización"| CUA01
    CU18 -->|"Generalización"| CUA02
    CU19 -->|"Generalización"| CUA02
    CU04 -->|"Generalización"| CUA03
    CU07 -->|"Generalización"| CUA03

    %% Relaciones de Inclusión («include»)
    CU10 ==>|"«include»<br/>PE-10.1"| CU12
    CU09 ==>|"«include»<br/>PE-09.1"| CU16

    %% Relaciones de Extensión («extend»)
    CU05 -.->|"«extend»<br/>PE-03.1"| CU03
    CU07 -.->|"«extend»<br/>PE-04.1"| CU04
    CU12 -.->|"«extend»<br/>PE-11.1"| CU11
    CU17 -.->|"«extend»<br/>PE-16.1 (APTO)"| CU16
    CU18 -.->|"«extend»<br/>PE-16.2 (> 0 ECTS)"| CU16
    CU19 -.->|"«extend»<br/>PE-16.2 (>= 6.0 ECTS)"| CU16
``` 
