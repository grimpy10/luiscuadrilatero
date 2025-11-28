"
juegoo
"
Class {
	#name : #Juego,
	#superclass : #Object,
	#instVars : [
		'jugadores',
		'tablero',
		'dadoTamano',
		'dadoPotenciador',
		'turnoActual',
		'turnoBloqueado',
		'ventanaJuego',
		'panelInfo',
		'panelDados',
		'tableroMorph',
		'figuraActual',
		'ultimoLargo',
		'ultimoAncho',
		'estadoTurno',
		'primeraTiradaHecha',
		'segundaTiradaHecha',
		'potenciadorObtenido'
	],
	#category : #Cuadrilatero
}

{ #category : #acciones }
Juego >> actualizarInfo [
    | texto potInfo vidasInfo |
    
    potInfo := ''.
    turnoActual tienePotenciadorRepetirTirada ifTrue: [
        potInfo := ' [POT: Repetir Tirada]' ].
    turnoActual tienePotenciadorBloquearTurno ifTrue: [
        potInfo := ' [POT: Bloquear Turno]' ].
    
    "NUEVA LÓGICA: Mostrar vidas de ambos jugadores"
    vidasInfo := String cr, 
                 'Vidas J1: ', jugadores first vidas asString, ' ❤️', String cr,
                 'Vidas J2: ', jugadores second vidas asString, ' ❤️'.
    
    texto := 'Turno: ', turnoActual nombre, potInfo, String cr,
             'Estado: ', self obtenerEstadoTurno, String cr,
             'Puntos J1: ', jugadores first puntosSuperficie asString, String cr,
             'Puntos J2: ', jugadores second puntosSuperficie asString,
             vidasInfo.
    panelInfo contents: texto.

]

{ #category : #Accion }
Juego >> actualizarPanelDados [
    | texto |
    
    primeraTiradaHecha ifFalse: [
        texto := 'Esperando primera tirada (potenciador)...'.
        panelDados contents: texto.
        ^ self ].
    
    segundaTiradaHecha ifFalse: [
        texto := 'Primera tirada completada. Esperando segunda tirada (tamaño)...'.
        panelDados contents: texto.
        ^ self ].
    
    texto := 'Tamaño de figura: [', ultimoLargo asString, '] x [', ultimoAncho asString, ']'.
    panelDados contents: texto.
]

{ #category : #acciones }
Juego >> actualizarPuntos [
    jugadores do: [ :j |
        | area |
        area := tablero calcularAreaDe: j.
        j puntosSuperficie: area ].
]

{ #category : #'as yet unclassified' }
Juego >> aplicarPotenciadorBloquearTurno [
    "Aplica el potenciador de bloquear turno después de colocar la figura"
    
    (turnoActual tienePotenciadorBloquearTurno) ifFalse: [ ^ self ].
    
    turnoActual usarPotenciador.
    
    "Bloquear al oponente"
    turnoBloqueado := jugadores detect: [ :j | j ~= turnoActual ] ifNone: [ nil ].
    
    UIManager default inform: '¡Potenciador activado! ', turnoActual nombre, 
        ' bloqueó el próximo turno del rival. ¡Juega de nuevo!'.
]

{ #category : #'as yet unclassified' }
Juego >> cambiarTurnoCompleto [
    "Cambia el turno y resetea completamente el estado"
    
    "Solo cambiar de jugador si no hay bloqueo activo o si el bloqueado no es el jugador actual"
    (turnoBloqueado isNil or: [ turnoBloqueado ~= turnoActual ]) ifTrue: [
        turnoActual := (turnoActual = jugadores first)
            ifTrue: [ jugadores second ]
            ifFalse: [ jugadores first ] ].
    
    "Resetear estado del turno"
    self resetearEstadoTurno.
    ultimoLargo := 0.
    ultimoAncho := 0.
    
    self actualizarPanelDados.
    self actualizarInfo.
]

{ #category : #acciones }
Juego >> cancelarColocacionFigura [
    figuraActual ifNil: [ ^ self ].
    
    "NUEVA LÓGICA: Perder una vida por cancelar el turno"
    turnoActual perderVida.
    
    UIManager default inform: 'Turno cancelado. ', turnoActual nombre, 
        ' pierde una vida. Vidas restantes: ', turnoActual vidas asString.
    
    figuraActual desactivarModoColocacion.
    figuraActual := nil.
    tableroMorph figuraActual: nil.
    
    tableroMorph changed.
    
    "Verificar si el jugador fue eliminado"
    turnoActual estaEliminado ifTrue: [
        self jugadorEliminado: turnoActual.
        ^ self ].
    
    "Cambiar turno completo"
    self cambiarTurnoCompleto.
]

{ #category : #acciones }
Juego >> confirmarColocacionFigura [
    | fila columna exito |
    
    figuraActual ifNil: [ ^ self ].
    
    fila := figuraActual obtenerFilaEnTablero: tablero.
    columna := figuraActual obtenerColumnaEnTablero: tablero.
    
    exito := tablero insertarFigura: figuraActual paraJugador: turnoActual enFila: fila columna: columna.
    
    exito ifTrue: [
        UIManager default inform: 'Figura colocada!'.
        figuraActual desactivarModoColocacion.
        figuraActual := nil.
        tableroMorph figuraActual: nil.
        
        self actualizarPuntos.
        tableroMorph changed.
        
        "Aplicar potenciador de bloquear turno si existe"
        self aplicarPotenciadorBloquearTurno.
        
        self verificarFinDelJuego.
        
        "Cambiar turno completo (resetea todo)"
        self cambiarTurnoCompleto ]
    ifFalse: [
        "NUEVA LÓGICA: Perder una vida por colocación inválida"
        turnoActual perderVida.
        UIManager default inform: '¡Colocación inválida! ', turnoActual nombre, 
            ' pierde una vida. Vidas restantes: ', turnoActual vidas asString.
        
        "Verificar si el jugador fue eliminado"
        turnoActual estaEliminado ifTrue: [
            self jugadorEliminado: turnoActual.
            ^ self ].
        
        "Continuar en modo colocación para que reintente"
        self actualizarInfo ].
]

{ #category : #acciones }
Juego >> continuarConTablero: tamano [
    tablero := Tablero new initializeConTamano: tamano.
    turnoActual := jugadores first.
    turnoBloqueado := nil.
    figuraActual := nil.
    ultimoLargo := 0.
    ultimoAncho := 0.
    self resetearEstadoTurno.
    self crearInterfaz.
]

{ #category : #acciones }
Juego >> crearInterfaz [
    | contenedor botonTirarDados botonJugar botonUsarPotenciador panelBotones |
    
    ventanaJuego := SystemWindow labelled: 'Juego de Tablero'.
    ventanaJuego model: self.
    
    contenedor := Morph new
        color: Color white;
        layoutPolicy: TableLayout new;
        listDirection: #topToBottom;
        hResizing: #spaceFill;
        vResizing: #spaceFill.
    
    panelInfo := StringMorph contents: 'Info del juego'.
    panelInfo color: Color black.
    
    panelDados := StringMorph contents: 'Esperando tiradas...'.
    panelDados color: Color blue.
    
    tableroMorph := TableroJuegoMorph new.
    tableroMorph juego: self.
    tableroMorph bounds: (0@0 extent: (tablero tamano * tablero tamañoCelda) @ (tablero tamano * tablero tamañoCelda)).
    
    panelBotones := Morph new
        layoutPolicy: TableLayout new;
        listDirection: #leftToRight;
        color: Color transparent;
        hResizing: #spaceFill;
        vResizing: #shrinkWrap.
    
    botonTirarDados := PluggableButtonMorph
        on: self
        getState: nil
        action: #tirarDados.
    botonTirarDados label: 'Tirar Dados'.
    botonTirarDados color: Color yellow.
    
    botonJugar := PluggableButtonMorph
        on: self
        getState: nil
        action: #jugarTurno.
    botonJugar label: 'Colocar Figura'.
    botonJugar color: Color green.
    
    botonUsarPotenciador := PluggableButtonMorph
        on: self
        getState: nil
        action: #usarPotenciadorRepetirTirada.
    botonUsarPotenciador label: 'Usar Potenciador'.
    botonUsarPotenciador color: Color magenta.
    
    panelBotones addMorphBack: botonTirarDados.
    panelBotones addMorphBack: botonJugar.
    panelBotones addMorphBack: botonUsarPotenciador.
    
    contenedor addMorphBack: panelInfo.
    contenedor addMorphBack: panelDados.
    contenedor addMorphBack: tableroMorph.
    contenedor addMorphBack: panelBotones.
    
    ventanaJuego addMorph: contenedor frame: (0@0 corner: 1@1).
    ventanaJuego openInWorld.
    self actualizarInfo.
]

{ #category : #'as yet unclassified' }
Juego >> guardarPotenciador: numero para: jugador [
    "Guarda el potenciador obtenido en la primera tirada"
    
    (numero = 1 or: [ numero = 2 ]) ifTrue: [
        potenciadorObtenido := PotenciadorRepetirTiradaTamano new initializeConNumero: numero.
        jugador potenciadorPendiente: potenciadorObtenido.
        UIManager default inform: '¡Obtuviste un Potenciador de Repetir Tirada! Lo puedes usar antes de colocar la figura.'.
        ^ self ].
    
    (numero = 5 or: [ numero = 6 ]) ifTrue: [
        potenciadorObtenido := PotenciadorBloquearTurnoRival new initializeConNumero: numero.
        jugador potenciadorPendiente: potenciadorObtenido.
        UIManager default inform: '¡Obtuviste un Potenciador de Bloquear Turno! Se aplicará después de colocar tu figura.'.
        ^ self ].
    
    "Números 3 y 4 no dan potenciador"
    UIManager default inform: 'No obtuviste potenciador en esta tirada.'.
]

{ #category : #acciones }
Juego >> inicializarDados [
    dadoTamano := Dado new initializeConCaras: 6.
    dadoPotenciador := Dado new initializeConCaras: 6.
]

{ #category : #acciones }
Juego >> inicializarJugadores [
    jugadores := OrderedCollection new.
    jugadores add: (Jugador new initializeConNombre: 'Jugador 1').
    jugadores add: (Jugador new initializeConNombre: 'Jugador 2').
]

{ #category : #acciones }
Juego >> iniciar [
    | selector |
    self inicializarJugadores.
    self inicializarDados.
    selector := SelectorTablero new.
    selector elegirTamanoParaJuego: self.
]

{ #category : #acciones }
Juego >> iniciarColocacionFigura: figura [
    figuraActual := figura.
    figuraActual x: 0.
    figuraActual y: 0.
    figuraActual activarModoColocacion.
    tableroMorph figuraActual: figuraActual.
    tableroMorph takeKeyboardFocus.
    UIManager default inform: 'Usa las flechas para mover, R para rotar, Enter para colocar, o ESC para saltar turno'.
]

{ #category : #'as yet unclassified' }
Juego >> jugadorEliminado: jugador [
    | ganador |
    
    "Encontrar al ganador (el otro jugador)"
    ganador := jugadores detect: [ :j | j ~= jugador ] ifNone: [ nil ].
    
    UIManager default inform: '¡', jugador nombre, ' perdió todas sus vidas!', String cr,
        '¡', ganador nombre, ' GANA EL JUEGO!', String cr,
        'Puntuación final:', String cr,
        ganador nombre, ': ', ganador puntosSuperficie asString, ' puntos', String cr,
        jugador nombre, ': ', jugador puntosSuperficie asString, ' puntos'.
    
    "Cerrar la ventana del juego"
    ventanaJuego ifNotNil: [ ventanaJuego delete ].
]

{ #category : #accessing }
Juego >> jugadores [
    ^ jugadores
]

{ #category : #acciones }
Juego >> jugarTurno [
    | figura jugActual |
    
    segundaTiradaHecha ifFalse: [
        UIManager default inform: 'Primero debes completar tus dos tiradas obligatorias.'.
        ^ self ].
    
    (figuraActual notNil and: [ figuraActual modoColocacion ])
        ifTrue: [
            UIManager default inform: 'Ya hay una figura en colocación. Confírmala o cancélala primero.'.
            ^ self ].
    
    jugActual := turnoActual.
    
    figura := (ultimoLargo = ultimoAncho)
        ifTrue: [ Cuadrado new initializeConLado: ultimoLargo ]
        ifFalse: [ Rectangulo new initializeConBase: ultimoAncho altura: ultimoLargo ].
    
    figura pasoMovimiento: tablero tamañoCelda.
    figura color: ((jugActual = jugadores first)
        ifTrue: [ Color red alpha: 0.7 ]
        ifFalse: [ Color blue alpha: 0.7 ]).
    
    self iniciarColocacionFigura: figura.
]

{ #category : #acciones }
Juego >> mostrarGanador [
    | ganador |
    ganador := jugadores first puntosSuperficie > jugadores second puntosSuperficie
        ifTrue: [ jugadores first ]
        ifFalse: [ jugadores second ].
    
    UIManager default inform: '¡Juego terminado! Ganador: ', ganador nombre,
             String cr, 'Puntos: ', ganador puntosSuperficie asString.
]

{ #category : #'as yet unclassified' }
Juego >> obtenerEstadoTurno [
    primeraTiradaHecha ifFalse: [ ^ 'Esperando 1ra tirada' ].
    segundaTiradaHecha ifFalse: [ ^ 'Esperando 2da tirada' ].
    (figuraActual notNil and: [ figuraActual modoColocacion ]) ifTrue: [ ^ 'Colocando figura' ].
    ^ 'Listo para colocar'.
]

{ #category : #'as yet unclassified' }
Juego >> realizarPrimeraTirada [
    | potNum |
    
    potNum := dadoPotenciador tirar.
    primeraTiradaHecha := true.
    
    UIManager default inform: turnoActual nombre, ' - Primera tirada (potenciador): ', potNum asString.
    
    "Aplicar potenciador si corresponde"
    self guardarPotenciador: potNum para: turnoActual.
    
    self actualizarPanelDados.
    self actualizarInfo.
]

{ #category : #'as yet unclassified' }
Juego >> realizarSegundaTirada [
    segundaTiradaHecha := true.
    ultimoLargo := dadoTamano tirar.
    ultimoAncho := dadoTamano tirar.
    
    self actualizarPanelDados.
    
    UIManager default inform: turnoActual nombre, ' - Segunda tirada (tamaño): ', 
        ultimoLargo asString, ' x ', ultimoAncho asString.
    
    self actualizarInfo.
]

{ #category : #'as yet unclassified' }
Juego >> resetearEstadoTurno [
    "Reinicia el estado del turno"
    primeraTiradaHecha := false.
    segundaTiradaHecha := false.
    potenciadorObtenido := nil.
]

{ #category : #accessing }
Juego >> tablero [
    ^ tablero
]

{ #category : #Accion }
Juego >> tirarDados [
    "Maneja las tiradas según el estado del turno"
    
    (figuraActual notNil and: [ figuraActual modoColocacion ])
        ifTrue: [
            UIManager default inform: 'Primero confirma o cancela la figura actual'.
            ^ self ].
    
    "Verificar si el turno está bloqueado"
    (turnoBloqueado = turnoActual) ifTrue: [
        UIManager default inform: turnoActual nombre, ' pierde este turno (bloqueado)'.
        turnoBloqueado := nil.
        self cambiarTurnoCompleto.
        ^ self ].
    
    "Primera tirada: obtener potenciador"
    primeraTiradaHecha ifFalse: [
        self realizarPrimeraTirada.
        ^ self ].
    
    "Segunda tirada: obtener tamaño de figura"
    segundaTiradaHecha ifFalse: [
        self realizarSegundaTirada.
        ^ self ].
    
    "No se permiten más tiradas"
    UIManager default inform: 'Ya realizaste tus dos tiradas. Ahora debes colocar la figura.'.
]

{ #category : #'as yet unclassified' }
Juego >> usarPotenciadorRepetirTirada [
    | confirmar |
    "Permite usar el potenciador de repetir tirada antes de colocar la figura"
    
    segundaTiradaHecha ifFalse: [
        UIManager default inform: 'Primero debes completar tus dos tiradas obligatorias.'.
        ^ self ].
    
    (figuraActual notNil and: [ figuraActual modoColocacion ])
        ifTrue: [
            UIManager default inform: 'Ya iniciaste la colocación. No puedes repetir la tirada ahora.'.
            ^ self ].
    
    (turnoActual tienePotenciadorRepetirTirada) ifFalse: [
        UIManager default inform: 'No tienes un potenciador de repetir tirada disponible.'.
        ^ self ].
    
    confirmar := UIManager default confirm: '¿Usar el Potenciador de Repetir Tirada? (Esto reemplazará tu tirada actual de ', 
        ultimoLargo asString, ' x ', ultimoAncho asString, ')'.
    
    confirmar ifTrue: [
        turnoActual usarPotenciador.
        ultimoLargo := dadoTamano tirar.
        ultimoAncho := dadoTamano tirar.
        self actualizarPanelDados.
        UIManager default inform: '¡Nueva tirada! Tamaño: ', ultimoLargo asString, ' x ', ultimoAncho asString.
        self actualizarInfo ].
]

{ #category : #acciones }
Juego >> verificarFinDelJuego [
    | celdasOcupadas totalCeldas |
    
    "Primero verificar si algún jugador fue eliminado"
    jugadores do: [ :j |
        j estaEliminado ifTrue: [
            self jugadorEliminado: j.
            ^ self ] ].
    
    "Si ambos tienen vidas, verificar condición de tablero lleno"
    totalCeldas := tablero tamano * tablero tamano.
    celdasOcupadas := 0.
    
    jugadores do: [ :j |
        celdasOcupadas := celdasOcupadas + j puntosSuperficie ].
    
    (celdasOcupadas >= (totalCeldas * 0.8)) ifTrue: [
        self mostrarGanador ].
]
