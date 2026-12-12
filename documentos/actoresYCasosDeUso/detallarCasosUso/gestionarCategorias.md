# 🗂️ Especificación de Caso de Uso: `gestionarCategorias()`
---

## 1. Contexto del Estado del Sistema

El **Diagrama de Contexto** muestra el comportamiento de alto nivel del caso de uso `gestionarCategorias()`. El sistema parte y retorna al estado estable **`CATEGORIAS_ABIERTO`**, permitiendo al secretario administrar el catálogo reglamentario sin abandonar la vista de gestión.

<div align=center>

|![](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/images/detallarCasosUso/contextoGestionarCategorias.svg)<hr>[Código fuente](https://github.com/Silviamontes43/26-27-IdSw1-SDR/blob/main/modelosUML/detallarCasoUso/contextoGestionarCategorias.md)|
|:-:|

</div>

---

## 2. Especificación Detallada: `gestionarCategorias()`

A continuación se detalla el contrato funcional y las reglas de negocio necesarias para administrar las categorías oficiales de actividades extracurriculares de la universidad.

### 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `gestionarCategorias()` |
| **Actor Principal** | **Secretario** |
| **Prioridad** | Alta (*Must Have*) |
| **Propósito** | Dar de alta, modificar o eliminar las categorías del reglamento universitario (deportes, debate y participación, cultura…) junto con el tope máximo de créditos validables (`ECTS`) en cada una. |
| **Precondiciones** | • El usuario está autenticado con el perfil exclusivo `Secretario`.<br>• El sistema se encuentra en el estado `CATEGORIAS_ABIERTO`. |
| **Postcondiciones** | • El catálogo de categorías queda actualizado con el alta, modificación o eliminación efectuada.<br>• El sistema retorna al estado `CATEGORIAS_ABIERTO` reflejando los cambios realizados. |

---

### 🔄 Flujo de Eventos

La interacción sigue estrictamente el vocabulario de requisitos (sin referencias a componentes de interfaz gráfica ni intenciones internas del actor).

#### ✅ Flujo Principal (*Happy Path* — Alta / Modificación de Categoría)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **secretario** selecciona la operación de crear una nueva categoría o modificar una existente
