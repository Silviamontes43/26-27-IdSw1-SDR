#  Especificación Detallada: `iniciarSesion()`
---

## 📋 Ficha Técnica

| Atributo | Descripción |
| :--- | :--- |
| **Caso de Uso** | `iniciarSesion()` |
| **Actor Principal** | **Usuario** (`Secretario`, `Organizador`, `Alumno`) |
| **Prioridad** | Alta |
| **Propósito** | Autenticar a un miembro de la universidad mediante sus credenciales institucionales y cargar la vista inicial correspondiente a su perfil exclusivo. |
| **Precondiciones** | • El sistema se encuentra en el estado `SESION_CERRADA`.<br>• El usuario dispone de una cuenta activa registrada en los sistemas de la universidad (`dni`, `nombre`, `apellidos`, `correoInstitucional`).<br>• El usuario tiene asignado un único perfil operativo en la plataforma (`Secretario`, `Organizador` o `Alumno`). |
| **Postcondiciones** | • Se ha iniciado una sesión válida vinculada al usuario y a su rol exclusivo.<br>• El sistema transiciona al estado `INICIO_ABIERTO` mostrando las opciones habilitadas para su perfil. |

---

### ✅ Flujo Principal (*Happy Path*)

| Paso | Interacción Actor — Sistema |
| :---: | :--- |
| **1** | El **usuario** solicita iniciar sesión en la plataforma. |
| **2** | El **usuario** introduce su correo institucional (o DNI) y su contraseña. |
| **3** | El **sistema** verifica la validez de las credenciales y comprueba el rol exclusivo asignado al usuario (`Secretario`, `Organizador` o `Alumno`). |
| **4** | El **sistema** registra la sesión activa y carga la pantalla inicial correspondiente a su perfil. |
| **5** | El caso de uso finaliza y el **sistema** transiciona al estado `INICIO_ABIERTO`. |

### ⚠️ Flujos Alternativos y Excepciones

| Código | Punto de desviación | Descripción y resolución del sistema |
| :---: | :--- | :--- |
| **`FA-01`** | **Paso 3** *(Credenciales incorrectas)* | Si el correo/DNI no existe o la contraseña no coincide con los registros, el **sistema** presenta un aviso de error de autenticación y regresa al **Paso 2** manteniendo el estado `SESION_CERRADA`. |
| **`FA-02`** | **Paso 3** *(Usuario sin rol asignado)* | Si las credenciales son válidas pero el usuario no tiene asignado ninguno de los tres perfiles del sistema, el **sistema** deniega el acceso, informa del motivo y retorna al estado `SESION_CERRADA`. |
| **`FA-03`** | **Paso 2** *(Cancelación)* | Si el **usuario** decide no continuar antes de enviar sus credenciales, el **sistema** permanece en el estado `SESION_CERRADA`. |

---

## 2. Requisitos No Funcionales

Para garantizar un acceso seguro y fiable a la plataforma, el caso de uso `iniciarSesion()` está sujeto a los siguientes criterios de calidad:

- **🔒 Confidencialidad y cifrado:** Las credenciales deben transmitirse sobre canales cifrados (`HTTPS`) y validarse mediante algoritmos de *hash* seguro, sin almacenarse nunca en texto plano.
- **⚡ Tiempo de respuesta ($< 1\text{ s}$):** La validación de credenciales y la carga de la vista correspondiente al perfil deben completarse en menos de un segundo.
- **🛡️ Exclusividad de perfil ($100\%$):** El sistema debe garantizar que una sesión activa quede vinculada a un único rol operativo (`Secretario`, `Organizador` o `Alumno`), impidiendo que una misma persona opere simultáneamente con dos perfiles distintos.

---

## 3. Diagrama de Estados Detallado (`iniciarSesion()`)

El siguiente diagrama modela la lógica interna completa del caso de uso. Utiliza nodos de decisión (`<<choice>>`) para representar las bifurcaciones de verificación de credenciales y asignación de rol, diferenciando visualmente la ruta exitosa (**verde**), la cancelación (**azul**) y las excepciones de acceso (**rojo**).

<div align=center>

|![](../images/DiagramaEstadosIniciarSesion.svg)<hr>[Código fuente](../modelosUML/diagramaEstadosIniciarSesion.puml)|
|:-:|

</div>
