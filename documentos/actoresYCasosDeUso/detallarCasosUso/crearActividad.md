# ➕ Especificación de Caso de Uso: `crearActividad()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra la transición de alto nivel provocada por el caso de uso `crearActividad()`. El sistema parte y retorna al estado estable **`ACTIVIDADES_ABIERTO`**, permitiendo al secretario dar de alta nuevas actividades en el catálogo oficial del curso.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoCrearActividad.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoCrearActividad.md)|
|:-:|

</div>

---

## 2. Especificación Detallada: `crearActividad()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para registrar una nueva actividad extracurricular en la plataforma de **Actividades Extracurriculares (UNEATLÁNTICO)**.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `crearActividad()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Dar de alta una nueva actividad extracurricular en el catálogo oficial indicando sus datos descriptivos, departamento, curso académico, categoría y al menos un rol de participación inicial. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• Existe al menos una categoría registrada en el catálogo del sistema.<br>• El sistema se encuentra en el estado `ACTIVIDADES_ABIERTO`. |
| **Postcondiciones** | • La actividad queda registrada en el catálogo en estado `abierta`.<br>• La actividad dispone de al menos un rol de participación asociado con sus créditos y requisitos.<br>• El sistema retorna al estado `ACTIVIDADES_ABIERTO` mostrando la actividad creada. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrict
