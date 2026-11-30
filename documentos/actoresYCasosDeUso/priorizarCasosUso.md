# Priorización de Casos de Uso

## 1. Criterios de Evaluación Aplicados

Para ordenar los casos de uso y asignar cada uno a una iteración del ciclo de vida iterativo e incremental, se evalúan los siguientes factores (escala **A** = Alto, **M** = Medio, **B** = Bajo):

1. **Riesgo técnico y de desarrollo (RT):** Complejidad algorítmica, reglas de negocio críticas o concurrencia.
2. **Contribución a la arquitectura (CA):** Capacidad del caso de uso para establecer y validar la arquitectura base del sistema.
3. **Dependencias (DEP):** Grado en que otros casos de uso dependen técnica o funcionalmente de este.
4. **Costo y esfuerzo (CE):** Esfuerzo estimado de análisis, diseño e implementación.
5. **Valor para el negocio y los usuarios (VN):** Impacto directo en los objetivos de UNEATLÁNTICO y de los actores.
6. **Visibilidad (VIS):** Impacto perceptible por los stakeholders y usuarios finales para validar el avance del proyecto.

---

## 2. Matriz de Priorización de Casos de Uso

| ID | Caso de Uso | Actor Principal | RT | CA | DEP | CE | VN | VIS | Prioridad | Fase / Iteración | Justificación |
| :--- | :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- | :--- | :--- |
| **CU-01** | Iniciar sesión | `Usuario` | M | A | A | B | A | A | **Crítica** | Elaboración (It. 1) | Establece la autenticación y el control de acceso por rol; dependencia bloqueante para todo el sistema. |
| **CU-03** | Crear actividad | `Secretario` | M | A | A | M | A | A | **Crítica** | Elaboración (It. 1) | Define las entidades raíz (`Actividad`, `Categoria`, `RolParticipacion`) y sus topes/créditos. |
| **CU-05** | Asignar organizador | `Secretario` | B | M | A | B | A | M | **Crítica** | Elaboración (It. 1) | Conecta el catálogo administrativo con la gestión operativa del `Organizador`. |
| **CU-10** | Añadir miembro a actividad | `Organizador` | M | A | A | M | A | A | **Crítica** | Elaboración (It. 1) | Genera la entidad transaccional central (`Participacion`) en estado `EN_CURSO`. |
| **CU-13** | Validar requisitos de participación | `Organizador` | M | M | A | M | A | A | **Crítica** | Elaboración (It. 1) | Establece el estado `APTO`/`NO_APTO`, requisito previo indispensable para diplomas y cómputo de créditos. |
| **CU-16** | Consultar historial extracurricular | `Alumno` | A | A | A | A | A | A | **Alta** | Elaboración (It. 2) | Mayor riesgo técnico: aplica el algoritmo de topes máximos por `Categoria` y calcula saldo disponible. |
| **CU-19** | Solicitar convalidación de optativa | `Alumno` | A | M | M | M | A | A | **Alta** | Elaboración (It. 2) | Regla de negocio crítica: valida disponibilidad de $\ge 6.0$ ECTS validables tras aplicar topes. |
| **CU-09** | Resolver solicitud | `Secretario` | A | M | M | M | A | A | **Alta** | Elaboración (It. 2) | Cierra el flujo de negocio descontando $6.0$ ECTS de forma consistente al aceptar convalidaciones. |
| **CU-06** | Cerrar actividad | `Secretario` | M | M | M | B | A | M | **Alta** | Elaboración (It. 2) | Consolida actas (`cerrada = true`) y bloquea la edición concurrente por parte del organizador. |
| **CU-17** | Descargar diploma | `Alumno` | M | B | B | M | A | A | **Media** | Construcción (It. 1) | Generación documental condicionada al estado `APTO`; alta visibilidad para el estudiante. |
| **CU-18** | Solicitar acreditación de historial | `Alumno` | B | B | B | B | M | M | **Media** | Construcción (It. 1) | Variante simplificada de solicitud sin impacto en el saldo de créditos. |
| **CU-04** | Editar o eliminar actividad | `Secretario` | B | B | B | B | M | M | **Media** | Construcción (It. 1) | Mantenimiento estándar sobre actividades abiertas sin participaciones consolidadas. |
| **CU-11** | Editar o eliminar miembro | `Organizador` | B | B | B | B | M | M | **Media** | Construcción (It. 1) | Mantenimiento operativo estándar de inscripciones mientras la actividad está abierta. |
| **CU-12** | Asignar rol de participación | `Organizador` | B | B | M | B | M | M | **Media** | Construcción (It. 1) | Recálculo automático de `creditosAsignados` al modificar el rol de un participante. |
| **CU-08** | Consultar actividades y expedientes | `Secretario` | B | B | B | M | M | M | **Media** | Construcción (It. 2) | Supervisión administrativa del catálogo y expedientes de cualquier estudiante. |
| **CU-07** | Modificar actividad cerrada | `Secretario` | M | B | B | B | M | B | **Baja** | Construcción (It. 2) | Flujo de excepción administrativa poco frecuente (correcciones excepcionales tras cierre). |
| **CU-14** | Exportar miembros a Excel | `Organizador` | B | B | B | M | M | M | **Baja** | Construcción (It. 2) | Generación de reporte externo sobre datos ya consolidados. |
| **CU-15** | Consultar actividades de otros cursos | `Organizador` | B | B | B | B | B | B | **Baja** | Construcción (It. 2) | Consulta histórica en modo solo lectura de cursos académicos anteriores. |
| **CU-02** | Cerrar sesión | `Usuario` | B | B | B | B | B | B | **Baja** | Construcción (It. 2) | Finalización estándar de la sesión activa del usuario. |

---

## 3. Planificación Iterativa Resultante

* **Elaboración — Iteración 1 (Núcleo arquitectónico y dependencias base):** `CU-01`, `CU-03`, `CU-05`, `CU-10`, `CU-13`.
* **Elaboración — Iteración 2 (Mitigación de riesgos de negocio y cálculo de créditos):** `CU-16`, `CU-19`, `CU-09`, `CU-06`.
* **Construcción — Iteración 1 (Operativa completa y generación de diplomas):** `CU-17`, `CU-18`, `CU-04`, `CU-11`, `CU-12`.
* **Construcción — Iteración 2 (Auditoría, excepciones, exportación e históricos):** `CU-08`, `CU-07`, `CU-14`, `CU-15`, `CU-02`.
