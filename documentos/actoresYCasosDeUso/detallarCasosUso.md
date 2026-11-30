# Especificación Detallada de Casos de Uso 

## Actor abstracto: `Usuario`

---

### CU-01: Iniciar sesión

* **Actor:** `Usuario` (`Secretario`, `Organizador` o `Alumno`).
* **Escenario:** Un miembro de la comunidad universitaria accede al sistema mediante sus credenciales institucionales para visualizar la vista correspondiente a su rol.
* **Precondiciones:** El `Usuario` no tiene una sesión activa y posee credenciales institucionales válidas.
* **Postcondiciones:** El `Usuario` dispone de una sesión activa y el sistema muestra la vista principal correspondiente a su rol.

**Flujo principal de eventos:**
1. El `Usuario` solicita iniciar sesión.
2. El sistema permite introducir el `correoInstitucional` y la contraseña.
3. El `Usuario` introduce su `correoInstitucional` y su contraseña, y solicita acceder.
4. El sistema presenta la vista correspondiente al rol del `Usuario` (`Secretario`, `Organizador` o `Alumno`).

**Flujos alternativos y excepciones:**
* **3a. Credenciales incorrectas:** El sistema muestra un aviso indicando que las credenciales no son válidas y regresa al paso 2.
* **3b. Campos vacíos:** El sistema muestra un aviso indicando que ambos campos son obligatorios y regresa al paso 2.

**Requisitos especiales y no funcionales:**
* *Seguridad:* Las credenciales deben transmitirse de forma cifrada.
* *Tiempo de respuesta:* La autenticación debe completarse en menos de $2$ segundos.

```mermaid
stateDiagram-v2
    [*] --> SolicitandoCredenciales : Usuario solicita iniciar sesión
    SolicitandoCredenciales --> SolicitandoCredenciales : [Credenciales inválidas o vacías] / Sistema muestra aviso
    SolicitandoCredenciales --> SesionActiva : Usuario introduce credenciales válidas y solicita acceder
    SesionActiva --> [*] : Sistema presenta vista del rol
```

---

### CU-02: Cerrar sesión

* **Actor:** `Usuario`.
* **Escenario:** Un usuario autenticado finaliza su sesión activa en el sistema de forma segura.
* **Precondiciones:** El `Usuario` tiene una sesión activa.
* **Postcondiciones:** La sesión del `Usuario` queda finalizada y se restringe el acceso a las funciones autenticadas.

**Flujo principal de eventos:**
1. El `Usuario` solicita cerrar sesión.
2. El sistema presenta la confirmación de cierre de sesión y muestra el acceso para iniciar sesión.

**Flujos alternativos y excepciones:**
* **1a. Sesión expirada previamente:** El sistema muestra un aviso indicando que la sesión ya había expirado y presenta el acceso para iniciar sesión.

**Requisitos especiales y no funcionales:**
* *Seguridad:* Una vez cerrada la sesión, cualquier solicitud posterior sin nueva autenticación debe ser rechazada.
* *Tiempo de respuesta:* El cierre de sesión debe completarse en menos de $1$ segundo.

```mermaid
stateDiagram-v2
    [*] --> SesionActiva
    SesionActiva --> SesionFinalizada : Usuario solicita cerrar sesión
    SesionFinalizada --> [*] : Sistema presenta acceso inicial
```

---

## Actor: `Secretario` *(hereda de `Usuario`)*

---

### CU-03: Crear actividad

* **Actor:** `Secretario`.
* **Escenario:** Secretaría da de alta una nueva actividad extracurricular en el catálogo oficial, definiendo su categoría normativa y sus roles de participación con créditos y requisitos.
* **Precondiciones:** El `Secretario` ha iniciado sesión y existen categorías normativas (`Categoria`) definidas en el sistema.
* **Postcondiciones:** Existe una nueva `Actividad` en estado abierta (`cerrada == false`) con sus `RolParticipacion` asociados.

**Flujo principal de eventos:**
1. El `Secretario` solicita crear una actividad.
2. El sistema permite introducir nombre, descripción, departamento, curso académico, `Categoria` y al menos un `RolParticipacion` (nombre del rol, créditos y requisitos).
3. El `Secretario` introduce los datos de la actividad y de sus roles de participación, y solicita confirmar el alta.
4. El sistema presenta la ficha de la nueva `Actividad` en estado abierta.

**Flujos alternativos y excepciones:**
* **3a. Datos obligatorios incompletos o créditos no válidos ($\le 0$):** El sistema muestra un aviso indicando los campos inválidos y regresa al paso 2.
* **3b. Actividad duplicada en el mismo curso académico:** El sistema muestra un aviso indicando que ya existe una actividad con el mismo nombre en ese curso y regresa al paso 2.

**Requisitos especiales y no funcionales:**
* *Regla de negocio:* Toda actividad debe tener asignada una `Categoria` (con su tope máximo) y al menos un `RolParticipacion`.
* *Precisión:* Los créditos de cada rol deben admitir valores decimales con precisión de $2$ decimales.

```mermaid
stateDiagram-v2
    [*] --> SolicitandoDatosActividad : Secretario solicita crear actividad
    SolicitandoDatosActividad --> SolicitandoDatosActividad : [Datos inválidos o duplicados] / Sistema muestra aviso
    SolicitandoDatosActividad --> ActividadCreada : Secretario introduce datos válidos y solicita confirmar
    ActividadCreada --> [*] : Sistema presenta ficha de actividad abierta
```

---

### CU-04: Editar o eliminar actividad

* **Actor:** `Secretario`.
* **Escenario:** Secretaría modifica los datos de una actividad abierta o la elimina si aún no tiene participaciones consolidadas.
* **Precondiciones:** El `Secretario` ha iniciado sesión y existe al menos una `Actividad` en estado abierta (`cerrada == false`).
* **Postcondiciones:** Los datos de la `Actividad` quedan actualizados, o bien la `Actividad` deja de existir en el catálogo.

**Flujo principal de eventos (Edición):**
1. El `Secretario` solicita consultar el catálogo de actividades.
2. El sistema muestra las actividades y permite solicitar la edición o eliminación de las actividades abiertas.
3. El `Secretario` solicita editar una actividad abierta.
4. El sistema muestra los datos actuales de la actividad y permite introducir modificaciones en sus campos y roles de participación.
5. El `Secretario` introduce las modificaciones y solicita confirmar.
6. El sistema presenta la ficha de la actividad con los datos actualizados.

**Flujos alternativos y excepciones:**
* **3a. El `Secretario` solicita eliminar la actividad:**
  1. El sistema muestra los datos de la actividad y permite solicitar la confirmación de eliminación.
  2. El `Secretario` solicita confirmar la eliminación.
  3. El sistema presenta el catálogo actualizado sin la actividad eliminada.
* **3a.2a. La actividad tiene participaciones consolidadas:** El sistema muestra un aviso indicando que no es posible eliminar una actividad con participaciones consolidadas y regresa al paso 2.
* **5a. Datos modificados no válidos:** El sistema muestra un aviso indicando el error y regresa al paso 4.

**Requisitos especiales y no funcionales:**
* *Integridad:* No se permite eliminar una actividad que posea participaciones consolidadas.
* *Tiempo de respuesta:* La actualización o eliminación debe reflejarse en menos de $2$ segundos.

```mermaid
stateDiagram-v2
    [*] --> CatalogoMostrado : Secretario solicita catálogo
    CatalogoMostrado --> EditandoActividad : Secretario solicita editar [Actividad abierta]
    EditandoActividad --> EditandoActividad : [Datos inválidos] / Sistema muestra aviso
    EditandoActividad --> ActividadActualizada : Secretario introduce cambios y solicita confirmar
    ActividadActualizada --> [*] : Sistema presenta actividad actualizada

    CatalogoMostrado --> ConfirmandoEliminacion : Secretario solicita eliminar [Actividad abierta]
    ConfirmandoEliminacion --> CatalogoMostrado : [Tiene participaciones consolidadas] / Sistema muestra aviso
    ConfirmandoEliminacion --> ActividadEliminada : Secretario solicita confirmar [Sin participaciones consolidadas]
    ActividadEliminada --> [*] : Sistema presenta catálogo actualizado
```

---

### CU-05: Asignar organizador

* **Actor:** `Secretario`.
* **Escenario:** Secretaría vincula un único `Organizador` responsable a una actividad del catálogo.
* **Precondiciones:** El `Secretario` ha iniciado sesión y existen al menos una `Actividad` y un `Organizador` registrado.
* **Postcondiciones:** La `Actividad` queda vinculada al único `Organizador` seleccionado.

**Flujo principal de eventos:**
1. El `Secretario` solicita asignar un organizador a una actividad.
2. El sistema muestra la lista de organizadores disponibles y permite introducir o seleccionar el `Organizador` deseado.
3. El `Secretario` introduce el `Organizador` elegido y solicita confirmar la asignación.
4. El sistema presenta la actividad con el `Organizador` vinculado.

**Flujos alternativos y excepciones:**
* **2a. No existen organizadores registrados:** El sistema muestra un aviso indicando que no hay organizadores disponibles y finaliza el caso de uso.
* **3a. La actividad ya tenía un organizador asignado:** El sistema muestra un aviso indicando que el nuevo `Organizador` reemplazará al anterior y permite solicitar la confirmación del cambio.

**Requisitos especiales y no funcionales:**
* *Regla de negocio:* Cada actividad tiene un único `Organizador` responsable asignado en un momento dado.
* *Tiempo de respuesta:* La asignación debe completarse en menos de $2$ segundos.

```mermaid
stateDiagram-v2
    [*] --> ListaOrganizadoresMostrada : Secretario solicita asignar organizador
    ListaOrganizadoresMostrada --> [*] : [Sin organizadores disponibles] / Sistema muestra aviso
    ListaOrganizadoresMostrada --> OrganizadorAsignado : Secretario introduce organizador y solicita confirmar
    OrganizadorAsignado --> [*] : Sistema presenta actividad con organizador
```

---

### CU-06: Cerrar actividad

* **Actor:** `Secretario`.
* **Escenario:** Secretaría cierra oficialmente una actividad al concluir su periodo, bloqueando cualquier modificación posterior por parte del organizador.
* **Precondiciones:** El `Secretario` ha iniciado sesión y la `Actividad` se encuentra abierta (`cerrada == false`).
* **Postcondiciones:** La `Actividad` pasa a estado `cerrada == true` y queda bloqueada para edición del `Organizador`.

**Flujo principal de eventos:**
1. El `Secretario` solicita cerrar una actividad abierta.
2. El sistema muestra el resumen de participantes y estados de la actividad, y permite solicitar la confirmación del cierre.
3. El `Secretario` solicita confirmar el cierre de la actividad.
4. El sistema presenta la actividad en estado `cerrada = true`.

**Flujos alternativos y excepciones:**
* **2a. Existen participaciones aún en estado `EN_CURSO`:** El sistema muestra un aviso informando del número de participaciones sin validar (`EN_CURSO`) y permite solicitar igualmente la confirmación del cierre o cancelar la operación.

**Requisitos especiales y no funcionales:**
* *Integridad:* El cambio a `cerrada = true` debe impedir de forma inmediata cualquier modificación concurrente del `Organizador`.
* *Trazabilidad:* Debe quedar registrada la fecha de cierre y el `Secretario` responsable.

```mermaid
stateDiagram-v2
    [*] --> ResumenCierreMostrado : Secretario solicita cerrar actividad
    ResumenCierreMostrado --> ActividadCerrada : Secretario solicita confirmar cierre
    ResumenCierreMostrado --> [*] : Secretario solicita cancelar
    ActividadCerrada --> [*] : Sistema presenta actividad cerrada (cerrada = true)
```

---

### CU-07: Modificar actividad cerrada

* **Actor:** `Secretario`.
* **Escenario:** Secretaría realiza una corrección excepcional sobre una actividad que ya había sido cerrada, mediante reapertura o edición administrativa.
* **Precondiciones:** El `Secretario` ha iniciado sesión y la `Actividad` se encuentra en estado `cerrada == true`.
* **Postcondiciones:** Los datos o el estado de cierre de la `Actividad` quedan actualizados según la corrección administrativa.

**Flujo principal de eventos:**
1. El `Secretario` solicita modificar una actividad cerrada.
2. El sistema muestra los datos de la actividad cerrada y permite introducir las correcciones administrativas o solicitar su reapertura (`cerrada = false`).
3. El `Secretario` introduce las correcciones (o solicita la reapertura) y solicita confirmar.
4. El sistema presenta la actividad con las modificaciones aplicadas.

**Flujos alternativos y excepciones:**
* **3a. Datos introducidos no válidos:** El sistema muestra un aviso indicando el error de validación y regresa al paso 2.

**Requisitos especiales y no funcionales:**
* *Seguridad:* Solo el actor `Secretario` está autorizado a ejecutar este caso de uso.
* *Trazabilidad:* Toda modificación sobre una actividad cerrada debe registrar fecha, hora y `Secretario` responsable.

```mermaid
stateDiagram-v2
    [*] --> DatosActividadCerradaMostrados : Secretario solicita modificar actividad cerrada
    DatosActividadCerradaMostrados --> DatosActividadCerradaMostrados : [Datos inválidos] / Sistema muestra aviso
    DatosActividadCerradaMostrados --> ActividadCorregida : Secretario introduce correcciones y solicita confirmar
    ActividadCorregida --> [*] : Sistema presenta actividad actualizada
```

---

### CU-08: Consultar actividades y expedientes

* **Actor:** `Secretario`.
* **Escenario:** Secretaría visualiza cualquier actividad del catálogo oficial o consulta el `HistorialExtracurricular` completo de cualquier estudiante.
* **Precondiciones:** El `Secretario` ha iniciado sesión.
* **Postcondiciones:** El sistema ha mostrado la información solicitada sin alterar los datos del dominio.

**Flujo principal de eventos:**
1. El `Secretario` solicita consultar actividades o expedientes de alumnos.
2. El sistema permite introducir criterios de búsqueda (curso académico, categoría, nombre de actividad, `dni` o `numeroCarnet` del alumno).
3. El `Secretario` introduce los criterios de búsqueda y solicita consultar.
4. El sistema presenta el listado de actividades coincidentes o el `HistorialExtracurricular` del alumno seleccionado (participaciones, estados y desglose de créditos).

**Flujos alternativos y excepciones:**
* **3a. Búsqueda sin coincidencias:** El sistema muestra un aviso indicando que no existen resultados para los criterios introducidos y regresa al paso 2.

**Requisitos especiales y no funcionales:**
* *Tiempo de respuesta:* Las consultas deben presentar resultados en menos de $2$ segundos.
* *Disponibilidad:* La consulta debe estar disponible en modo solo lectura sin bloquear operaciones de escritura.

```mermaid
stateDiagram-v2
    [*] --> SolicitandoCriterios : Secretario solicita consultar
    SolicitandoCriterios --> SolicitandoCriterios : [Sin resultados] / Sistema muestra aviso
    SolicitandoCriterios --> ResultadosMostrados : Secretario introduce criterios válidos
    ResultadosMostrados --> [*] : Sistema presenta actividades o expediente
```

---

### CU-09: Resolver solicitud

* **Actor:** `Secretario`.
* **Escenario:** Secretaría evalúa una `Solicitud` en estado `PENDIENTE` (`ACREDITACION_HISTORIAL` o `CONVALIDACION_OPTATIVA`), determinando su aceptación o rechazo, y aplicando el descuento de $6.0$ ECTS cuando corresponde.
* **Precondiciones:** El `Secretario` ha iniciado sesión y existe al menos una `Solicitud` en estado `PENDIENTE`.
* **Postcondiciones:** La `Solicitud` queda en estado `ACEPTADA` o `RECHAZADA` (con motivo). Si es `CONVALIDACION_OPTATIVA` y pasa a `ACEPTADA`, el saldo disponible del `Alumno` se reduce en $6.0$ ECTS.

**Flujo principal de eventos:**
1. El `Secretario` solicita consultar las solicitudes pendientes.
2. El sistema muestra la lista de solicitudes en estado `PENDIENTE` y permite solicitar el detalle de cada una.
3. El `Secretario` solicita consultar una solicitud concreta.
4. El sistema presenta los datos de la solicitud, los datos del `Alumno` y su `HistorialExtracurricular` con el desglose de créditos por categoría, y permite solicitar su aceptación o rechazo.
5. El `Secretario` solicita aceptar la solicitud.
6. El sistema muestra el resumen de la resolución (indicando el descuento de $6.0$ ECTS si es `CONVALIDACION_OPTATIVA`) y permite solicitar la confirmación.
7. El `Secretario` solicita confirmar la resolución.
8. El sistema presenta la solicitud en estado `ACEPTADA` y actualiza el saldo disponible del `Alumno` si aplica.

**Flujos alternativos y excepciones:**
* **5a. El `Secretario` solicita rechazar la solicitud:**
  1. El sistema permite introducir el motivo del rechazo.
  2. El `Secretario` introduce el motivo del rechazo y solicita confirmar.
  3. El sistema presenta la solicitud en estado `RECHAZADA` junto con el motivo introducido.
* **5a.2a. Motivo de rechazo vacío:** El sistema muestra un aviso indicando que el motivo de rechazo es obligatorio y regresa al paso 5a.1.

**Requisitos especiales y no funcionales:**
* *Regla de negocio:* Una solicitud ya resuelta no puede volver a resolverse para evitar descuentos duplicados.
* *Tiempo de recuperación:* Ante cualquier fallo durante la confirmación, el estado de la solicitud y el saldo de créditos deben permanecer consistentes.

```mermaid
stateDiagram-v2
    [*] --> ListaPendientesMostrada : Secretario solicita solicitudes pendientes
    ListaPendientesMostrada --> DetalleSolicitudMostrado : Secretario solicita detalle
    DetalleSolicitudMostrado --> ConfirmacionAceptacion : Secretario solicita aceptar
    ConfirmacionAceptacion --> SolicitudAceptada : Secretario solicita confirmar [Descuenta 6.0 ECTS si convalidación]
    SolicitudAceptada --> [*] : Sistema presenta estado ACEPTADA

    DetalleSolicitudMostrado --> SolicitandoMotivoRechazo : Secretario solicita rechazar
    SolicitandoMotivoRechazo --> SolicitandoMotivoRechazo : [Motivo vacío] / Sistema muestra aviso
    SolicitandoMotivoRechazo --> SolicitudRechazada : Secretario introduce motivo y solicita confirmar
    SolicitudRechazada --> [*] : Sistema presenta estado RECHAZADA
```

---

## Actor: `Organizador` *(hereda de `Usuario`)*

---

### CU-10: Añadir miembro a actividad

* **Actor:** `Organizador`.
* **Escenario:** Un organizador inscribe a un estudiante en una actividad abierta asignada durante el curso vigente, creando su `Participacion` en estado `EN_CURSO` con su rol correspondiente.
* **Precondiciones:** El `Organizador` ha iniciado sesión y tiene asignada al menos una `Actividad` abierta (`cerrada == false`) del curso vigente.
* **Postcondiciones:** Se crea una `Participacion` en estado `EN_CURSO` vinculada al `Alumno`, la `Actividad` y el `RolParticipacion`, con `creditosAsignados` calculados.

**Flujo principal de eventos:**
1. El `Organizador` solicita consultar sus actividades abiertas.
2. El sistema muestra las actividades abiertas asignadas y permite solicitar la incorporación de un miembro.
3. El `Organizador` solicita introducir un nuevo miembro en una actividad.
4. El sistema permite introducir el `dni` o `numeroCarnet` del alumno y el `RolParticipacion`.
5. El `Organizador` introduce el identificador del alumno y el `RolParticipacion`.
6. El sistema muestra los datos del `Alumno`, los `creditosAsignados` del rol y permite solicitar la confirmación.
7. El `Organizador` solicita confirmar la inscripción.
8. El sistema presenta el listado actualizado de miembros con el nuevo participante en estado `EN_CURSO`.

**Flujos alternativos y excepciones:**
* **5a. Alumno no encontrado:** El sistema muestra un aviso indicando que no existe ningún `Alumno` con ese identificador y regresa al paso 4.
* **5b. Alumno ya inscrito:** El sistema muestra un aviso indicando que el `Alumno` ya pertenece a la actividad y regresa al paso 2.
* **7a. Actividad cerrada concurrentemente:** El sistema muestra un aviso indicando que la actividad está cerrada y finaliza sin registrar la participación.

**Requisitos especiales y no funcionales:**
* *Regla de negocio:* No se permiten participaciones duplicadas del mismo alumno en la misma actividad.
* *Tiempo de respuesta:* La búsqueda del estudiante debe presentar resultados en menos de $2$ segundos.

```mermaid
stateDiagram-v2
    [*] --> ActividadesAbiertasMostradas : Organizador solicita actividades
    ActividadesAbiertasMostradas --> SolicitandoDatosMiembro : Organizador solicita introducir miembro
    SolicitandoDatosMiembro --> SolicitandoDatosMiembro : [Alumno no encontrado] / Sistema muestra aviso
    SolicitandoDatosMiembro --> ActividadesAbiertasMostradas : [Alumno ya inscrito] / Sistema muestra aviso
    SolicitandoDatosMiembro --> DatosValidados : Organizador introduce DNI/carnet y rol válidos
    DatosValidados --> ParticipacionRegistrada : Organizador solicita confirmar [Actividad abierta]
    DatosValidados --> [*] : [Actividad cerrada] / Sistema muestra aviso
    ParticipacionRegistrada --> [*] : Sistema presenta listado actualizado
```

---

### CU-11: Editar o eliminar miembro

* **Actor:** `Organizador`.
* **Escenario:** Un organizador modifica los datos de inscripción de un participante o lo da de baja mientras la actividad permanece abierta.
* **Precondiciones:** El `Organizador` ha iniciado sesión y la `Actividad` asignada está abierta (`cerrada == false`) con al menos un miembro inscrito.
* **Postcondiciones:** Los datos de la `Participacion` quedan actualizados, o bien la `Participacion` queda eliminada de la actividad.

**Flujo principal de eventos (Edición):**
1. El `Organizador` solicita consultar los miembros de una actividad abierta.
2. El sistema muestra el listado de participantes y permite solicitar la edición o eliminación de cada miembro.
3. El `Organizador` solicita editar un miembro.
4. El sistema muestra los datos actuales de la inscripción y permite introducir modificaciones.
5. El `Organizador` introduce los cambios y solicita confirmar.
6. El sistema presenta el listado actualizado con los cambios aplicados.

**Flujos alternativos y excepciones:**
* **3a. El `Organizador` solicita eliminar un miembro:**
  1. El sistema muestra los datos del participante y permite solicitar la confirmación de la baja.
  2. El `Organizador` solicita confirmar la baja.
  3. El sistema presenta el listado de miembros sin el participante eliminado.
* **5a. Actividad cerrada durante la operación:** El sistema muestra un aviso indicando que la actividad ha sido cerrada y finaliza sin aplicar cambios.

**Requisitos especiales y no funcionales:**
* *Integridad:* Solo se permiten ediciones o bajas mientras `cerrada == false`.
* *Tiempo de respuesta:* La operación debe completarse en menos de $2$ segundos.

```mermaid
stateDiagram-v2
    [*] --> ListadoMiembrosMostrado : Organizador solicita miembros
    ListadoMiembrosMostrado --> EditandoMiembro : Organizador solicita editar [Actividad abierta]
    EditandoMiembro --> MiembroActualizado : Organizador introduce cambios y solicita confirmar
    MiembroActualizado --> [*] : Sistema presenta listado actualizado

    ListadoMiembrosMostrado --> ConfirmandoBaja : Organizador solicita eliminar [Actividad abierta]
    ConfirmandoBaja --> MiembroEliminado : Organizador solicita confirmar baja
    MiembroEliminado --> [*] : Sistema presenta listado actualizado
```

---

### CU-12: Asignar rol de participación

* **Actor:** `Organizador`.
* **Escenario:** Un organizador asigna o cambia el `RolParticipacion` de un miembro inscrito en una actividad abierta, recalculando automáticamente sus `creditosAsignados`.
* **Precondiciones:** El `Organizador` ha iniciado sesión, la `Actividad` está abierta (`cerrada == false`) y el miembro posee una `Participacion` activa.
* **Postcondiciones:** La `Participacion` queda asociada al nuevo `RolParticipacion` y sus `creditosAsignados` quedan actualizados automáticamente.

**Flujo principal de eventos:**
1. El `Organizador` solicita asignar o cambiar el rol de un miembro de una actividad abierta.
2. El sistema muestra los roles disponibles (`RolParticipacion`) con sus créditos correspondientes y permite introducir la selección.
3. El `Organizador` introduce el nuevo `RolParticipacion` y solicita confirmar.
4. El sistema presenta la participación actualizada con el nuevo rol y los `creditosAsignados` recalculados.

**Flujos alternativos y excepciones:**
* **3a. Actividad cerrada concurrentemente:** El sistema muestra un aviso indicando que la actividad está cerrada y finaliza sin modificar el rol.

**Requisitos especiales y no funcionales:**
* *Precisión:* El recálculo de `creditosAsignados` debe corresponder exactamente a los créditos definidos en el `RolParticipacion` seleccionado.
* *Tiempo de respuesta:* El recálculo y actualización deben completarse en menos de $1$ segundo.

```mermaid
stateDiagram-v2
    [*] --> RolesDisponiblesMostrados : Organizador solicita cambiar rol
    RolesDisponiblesMostrados --> RolAsignado : Organizador introduce rol y solicita confirmar [Actividad abierta]
    RolesDisponiblesMostrados --> [*] : [Actividad cerrada] / Sistema muestra aviso
    RolAsignado --> [*] : Sistema presenta créditos recalculados
```

---

### CU-13: Validar requisitos de participación

* **Actor:** `Organizador`.
* **Escenario:** Al finalizar la actividad, el organizador evalúa el cumplimiento de los requisitos del rol de cada participante y establece su estado en `APTO` o `NO_APTO`.
* **Precondiciones:** El `Organizador` ha iniciado sesión y la `Actividad` asignada está abierta (`cerrada == false`) con participantes inscritos.
* **Postcondiciones:** Cada `Participacion` evaluada pasa a estado `APTO` o `NO_APTO`.

**Flujo principal de eventos:**
1. El `Organizador` solicita validar las participaciones de una actividad abierta.
2. El sistema muestra la lista de participantes con su rol, requisitos y estado actual, y permite introducir la calificación (`APTO` o `NO_APTO`) para cada uno.
3. El `Organizador` introduce el estado (`APTO` o `NO_APTO`) para los participantes y solicita confirmar las validaciones.
4. El sistema presenta el listado de participantes con los nuevos estados consolidados.

**Flujos alternativos y excepciones:**
* **3a. Actividad cerrada antes de confirmar:** El sistema muestra un aviso indicando que la actividad ha sido cerrada por Secretaría y finaliza sin guardar cambios.

**Requisitos especiales y no funcionales:**
* *Regla de negocio:* Solo las participaciones en estado `APTO` habilitan la descarga de diplomas y computan créditos validables.
* *Tiempo de respuesta:* La validación en lote de hasta $200$ participantes debe completarse en menos de $3$ segundos.

```mermaid
stateDiagram-v2
    [*] --> ListadoEvaluacionMostrado : Organizador solicita validar participaciones
    ListadoEvaluacionMostrado --> ValidacionesRegistradas : Organizador introduce APTO/NO_APTO y solicita confirmar [Actividad abierta]
    ListadoEvaluacionMostrado --> [*] : [Actividad cerrada] / Sistema muestra aviso
    ValidacionesRegistradas --> [*] : Sistema presenta estados actualizados
```

---

### CU-14: Exportar miembros a Excel

* **Actor:** `Organizador`.
* **Escenario:** Un organizador genera un archivo descargable en formato Excel con el listado de participantes, roles, créditos y estados de una actividad asignada.
* **Precondiciones:** El `Organizador` ha iniciado sesión y tiene acceso a la `Actividad` (abierta o cerrada).
* **Postcondiciones:** El sistema ha proporcionado el archivo Excel descargable con los datos actualizados de los participantes.

**Flujo principal de eventos:**
1. El `Organizador` solicita exportar a Excel el listado de miembros de una actividad.
2. El sistema presenta el archivo Excel generado con el listado de participantes, sus roles, `creditosAsignados` y estados (`EN_CURSO`, `APTO`, `NO_APTO`).

**Flujos alternativos y excepciones:**
* **1a. Actividad sin miembros inscritos:** El sistema muestra un aviso indicando que la actividad no tiene participantes registrados y no genera el archivo.

**Requisitos especiales y no funcionales:**
* *Formato:* El archivo debe ser compatible con formato estándar `.xlsx` y codificación UTF-8 para caracteres especiales.
* *Tiempo de respuesta:* La generación del archivo para hasta $500$ miembros debe completarse en menos de $5$ segundos.

```mermaid
stateDiagram-v2
    [*] --> VerificandoMiembros : Organizador solicita exportar a Excel
    VerificandoMiembros --> [*] : [Sin miembros] / Sistema muestra aviso
    VerificandoMiembros --> ArchivoGenerado : [Con miembros] / Sistema genera Excel
    ArchivoGenerado --> [*] : Sistema presenta archivo descargable
```

---

### CU-15: Consultar actividades de otros cursos

* **Actor:** `Organizador`.
* **Escenario:** Un organizador visualiza en modo solo lectura las actividades que tuvo asignadas y sus listados de participantes en cursos académicos anteriores.
* **Precondiciones:** El `Organizador` ha iniciado sesión.
* **Postcondiciones:** El sistema muestra las actividades históricas en modo solo lectura sin permitir modificaciones.

**Flujo principal de eventos:**
1. El `Organizador` solicita consultar actividades de otros cursos académicos.
2. El sistema muestra los cursos académicos anteriores disponibles y permite introducir la selección de un curso.
3. El `Organizador` introduce el curso académico y solicita consultar.
4. El sistema presenta las actividades asignadas al `Organizador` en dicho curso y permite solicitar el detalle de sus participantes en modo solo lectura.

**Flujos alternativos y excepciones:**
* **3a. Sin actividades en el curso seleccionado:** El sistema muestra un aviso indicando que no tuvo actividades asignadas en ese curso académico y regresa al paso 2.

**Requisitos especiales y no funcionales:**
* *Seguridad:* Todas las acciones de alta, edición, baja y validación deben permanecer deshabilitadas en consultas históricas.
* *Tiempo de respuesta:* La carga del histórico debe completarse en menos de $2$ segundos.

```mermaid
stateDiagram-v2
    [*] --> CursosAnterioresMostrados : Organizador solicita otros cursos
    CursosAnterioresMostrados --> CursosAnterioresMostrados : [Sin actividades en el curso] / Sistema muestra aviso
    CursosAnterioresMostrados --> ActividadesHistoricasMostradas : Organizador introduce curso válido
    ActividadesHistoricasMostradas --> [*] : Sistema presenta vista solo lectura
```

---

## Actor: `Alumno` *(hereda de `Usuario`)*

---

### CU-16: Consultar historial extracurricular

* **Actor:** `Alumno`.
* **Escenario:** Un estudiante consulta todas sus participaciones, los diplomas disponibles y el desglose completo de sus créditos (acumulados, validables aplicando topes máximos por categoría, canjeados y disponibles).
* **Precondiciones:** El `Alumno` ha iniciado sesión.
* **Postcondiciones:** El sistema muestra el `HistorialExtracurricular` actualizado del estudiante.

**Flujo principal de eventos:**
1. El `Alumno` solicita consultar su historial extracurricular.
2. El sistema presenta todas las participaciones del `Alumno`, los diplomas disponibles y el desglose de créditos (acumulados, validables por `Categoria` tras aplicar topes máximos, canjeados y disponibles), y permite introducir filtros por curso o categoría.
3. El `Alumno` introduce opcionalmente un filtro de curso o `Categoria` y solicita filtrar.
4. El sistema presenta el listado de participaciones filtrado manteniendo el resumen global de créditos.

**Flujos alternativos y excepciones:**
* **1a. Alumno sin participaciones registradas:** El sistema muestra el historial vacío con todos los saldos de créditos en $0.0$ ECTS.
* **3a. Filtro sin resultados:** El sistema muestra un aviso indicando que no hay participaciones para el filtro aplicado.

**Requisitos especiales y no funcionales:**
* *Precisión:* El cálculo de créditos validables debe aplicar estrictamente el tope máximo de cada `Categoria` antes de totalizar el saldo disponible.
* *Tiempo de respuesta:* La carga del historial y el cálculo de créditos deben completarse en menos de $2$ segundos.

```mermaid
stateDiagram-v2
    [*] --> HistorialMostrado : Alumno solicita consultar historial
    HistorialMostrado --> HistorialFiltrado : Alumno introduce filtros de curso/categoría
    HistorialFiltrado --> [*] : Sistema presenta listado filtrado
    HistorialMostrado --> [*] : Fin de consulta
```

---

### CU-17: Descargar diploma

* **Actor:** `Alumno`.
* **Escenario:** Un estudiante genera y descarga el certificado acreditativo de una actividad en la que ha obtenido la calificación de `APTO`.
* **Precondiciones:** El `Alumno` ha iniciado sesión y la `Participacion` seleccionada se encuentra en estado `APTO`.
* **Postcondiciones:** El sistema proporciona al `Alumno` el diploma acreditativo descargable.

**Flujo principal de eventos:**
1. El `Alumno` solicita descargar el diploma de una participación en estado `APTO`.
2. El sistema presenta el certificado acreditativo descargable con los datos del `Alumno`, la `Actividad`, el `RolParticipacion`, el curso académico y los créditos obtenidos.

**Flujos alternativos y excepciones:**
* **1a. Participación en estado `EN_CURSO` o `NO_APTO`:** El sistema no permite solicitar la descarga del diploma y muestra un aviso indicando que solo está disponible para participaciones en estado `APTO`.

**Requisitos especiales y no funcionales:**
* *Formato:* El diploma debe generarse en formato PDF oficial no editable.
* *Tiempo de respuesta:* La generación del certificado debe completarse en menos de $3$ segundos.

```mermaid
stateDiagram-v2
    [*] --> VerificandoEstado : Alumno solicita descargar diploma
    VerificandoEstado --> [*] : [Estado != APTO] / Sistema muestra aviso
    VerificandoEstado --> DiplomaGenerado : [Estado == APTO] / Sistema genera certificado
    DiplomaGenerado --> [*] : Sistema presenta diploma descargable
```

---

### CU-18: Solicitar acreditación de historial

* **Actor:** `Alumno`.
* **Escenario:** Un estudiante crea una solicitud oficial de tipo `ACREDITACION_HISTORIAL` para certificar sus méritos en el expediente académico sin consumir créditos de su saldo.
* **Precondiciones:** El `Alumno` ha iniciado sesión y posee créditos acumulados ($> 0$ ECTS).
* **Postcondiciones:** Se registra una `Solicitud` de tipo `ACREDITACION_HISTORIAL` en estado `PENDIENTE` sin alterar el saldo de créditos disponibles.

**Flujo principal de eventos:**
1. El `Alumno` solicita la acreditación de su historial extracurricular.
2. El sistema muestra el resumen de los méritos acumulados a acreditar y permite solicitar la confirmación del envío.
3. El `Alumno` solicita confirmar el envío de la solicitud.
4. El sistema presenta el justificante de la `Solicitud` (`ACREDITACION_HISTORIAL`) en estado `PENDIENTE`.

**Flujos alternativos y excepciones:**
* **1a. Créditos acumulados iguales a $0$ ECTS:** El sistema muestra un aviso indicando que se requiere tener créditos acumulados ($> 0$ ECTS) para tramitar la acreditación y finaliza el caso de uso.

**Requisitos especiales y no funcionales:**
* *Regla de negocio:* Este tipo de solicitud no descuenta créditos del saldo disponible del estudiante.
* *Disponibilidad:* El trámite debe estar disponible al menos un $99.5\%$ del tiempo.

```mermaid
stateDiagram-v2
    [*] --> VerificandoCreditos : Alumno solicita acreditación de historial
    VerificandoCreditos --> [*] : [Créditos acumulados == 0] / Sistema muestra aviso
    VerificandoCreditos --> ResumenMostrado : [Créditos acumulados > 0] / Sistema muestra resumen
    ResumenMostrado --> SolicitudPendiente : Alumno solicita confirmar envío
    SolicitudPendiente --> [*] : Sistema presenta justificante (PENDIENTE)
```

---

### CU-19: Solicitar convalidación de optativa

* **Actor:** `Alumno`.
* **Escenario:** Un estudiante crea una solicitud oficial de tipo `CONVALIDACION_OPTATIVA` para canjear $6.0$ ECTS validables por el reconocimiento de una asignatura optativa.
* **Precondiciones:** El `Alumno` ha iniciado sesión y dispone de al menos $6.0$ ECTS validables disponibles tras aplicar el límite máximo de cada `Categoria`.
* **Postcondiciones:** Existe una `Solicitud` de tipo `CONVALIDACION_OPTATIVA` en estado `PENDIENTE` asociada al `Alumno`.

**Flujo principal de eventos:**
1. El `Alumno` solicita la convalidación de optativa desde su historial extracurricular.
2. El sistema muestra el resumen de los $6.0$ ECTS validables que respaldan la solicitud y permite solicitar su envío definitivo.
3. El `Alumno` solicita confirmar el envío de la solicitud.
4. El sistema presenta el justificante de registro de la `Solicitud` (`CONVALIDACION_OPTATIVA`) en estado `PENDIENTE`.

**Flujos alternativos y excepciones:**
* **1a. Saldo de créditos validables insuficiente ($< 6.0$ ECTS):** El sistema muestra el saldo disponible actual e indica cuántos créditos validables faltan para alcanzar $6.0$ ECTS, finalizando el caso de uso.
* **1b. Solicitud pendiente que compromete el saldo:** El sistema muestra un aviso indicando que ya existe una solicitud de convalidación en estado `PENDIENTE` y el saldo restante es inferior a $6.0$ ECTS, finalizando el caso de uso.

**Requisitos especiales y no funcionales:**
* *Precisión:* El cálculo de créditos validables tras aplicar topes debe manejarse con precisión exacta de $2$ decimales.
* *Disponibilidad:* El servicio debe estar disponible al menos un $99.5\%$ del tiempo durante los periodos de matrícula y solicitud.

```mermaid
stateDiagram-v2
    [*] --> VerificandoSaldo : Alumno solicita convalidación de optativa
    VerificandoSaldo --> [*] : [Saldo validable < 6.0 ECTS o comprometido] / Sistema muestra aviso
    VerificandoSaldo --> ResumenSolicitudMostrado : [Saldo validable >= 6.0 ECTS] / Sistema muestra resumen
    ResumenSolicitudMostrado --> SolicitudPendiente : Alumno solicita confirmar envío
    SolicitudPendiente --> [*] : Sistema presenta justificante (PENDIENTE)
```
