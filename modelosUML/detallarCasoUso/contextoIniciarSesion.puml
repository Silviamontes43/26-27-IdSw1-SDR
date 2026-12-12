@startuml iniciarSesion

skinparam linetype polyline

SESION_CERRADA -[#green]-> iniciarSesion
note on link
<b>Usuario</b> solicita iniciar sesión
end note

state iniciarSesion as "iniciarSesion()" {

    state " " as IntroduciendoCredenciales
    state c1 <<choice>>
    state c2 <<choice>>

    [*] -[#green]-> IntroduciendoCredenciales
    note on link
    <b>Sistema</b> solicita credenciales
    end note

    IntroduciendoCredenciales -[#green]-> c1
    note on link
    <b>Usuario</b> introduce correo/DNI y contraseña
    end note

    c1 -[#red]-> IntroduciendoCredenciales
    note on link
    [credenciales incorrectas]
    <b>Sistema</b> muestra error de autenticación
    end note

    c1 -[#green]-> c2
    note on link
    [credenciales válidas]
    <b>Sistema</b> comprueba perfil exclusivo asignado
    end note

    c2 -[#green]-> [*]
    note on link
    [rol único válido asignado]
    <b>Sistema</b> inicia sesión y carga vista del perfil
    end note

    c2 -[#red]-> [*]
    note on link
    [sin rol asignado]
    <b>Sistema</b> deniega acceso y cancela inicio
    end note

    IntroduciendoCredenciales -[#blue]-> [*]
    note on link
    <b>Usuario</b> cancela
    <b>Sistema</b> cancela el inicio de sesión
    end note
}

state INICIO_ABIERTO

iniciarSesion -[#green]-> INICIO_ABIERTO

@enduml
