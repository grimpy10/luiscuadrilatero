"
jugadoor
"
Class {
	#name : #Jugador,
	#superclass : #Object,
	#instVars : [
		'nombre',
		'potenciadorPendiente',
		'puntosSuperficie',
		'vidas'
	],
	#category : #Cuadrilatero
}

{ #category : #'as yet unclassified' }
Jugador >> estaEliminado [
    "Retorna true si el jugador perdió todas sus vidas"
    ^ vidas <= 0
]

{ #category : #initialization }
Jugador >> initialize [
    super initialize.
    nombre := ''.
    potenciadorPendiente := nil.
    puntosSuperficie := 0.
    vidas := 3.
]

{ #category : #initialization }
Jugador >> initializeConNombre: unNombre [
    nombre := unNombre.
    potenciadorPendiente := nil.
    puntosSuperficie := 0.
    ^ self
]

{ #category : #accessing }
Jugador >> nombre [
    ^ nombre
]

{ #category : #'as yet unclassified' }
Jugador >> perderVida [
    "Resta una vida al jugador"
    vidas := vidas - 1.
]

{ #category : #accessing }
Jugador >> potenciadorPendiente [
    ^ potenciadorPendiente
]

{ #category : #accessing }
Jugador >> potenciadorPendiente: unPotenciador [
    potenciadorPendiente := unPotenciador.

]

{ #category : #accessing }
Jugador >> puntosSuperficie [
    ^ puntosSuperficie
]

{ #category : #accessing }
Jugador >> puntosSuperficie: puntos [
    puntosSuperficie := puntos.
]

{ #category : #'as yet unclassified' }
Jugador >> tienePotenciadorBloquearTurno [
    ^ potenciadorPendiente notNil and: [ 
        potenciadorPendiente class = PotenciadorBloquearTurnoRival ]
]

{ #category : #acciones }
Jugador >> tienePotenciadorPendiente [
    ^ potenciadorPendiente notNil
]

{ #category : #'as yet unclassified' }
Jugador >> tienePotenciadorRepetirTirada [
    ^ potenciadorPendiente notNil and: [ 
        potenciadorPendiente class = PotenciadorRepetirTiradaTamano ]
]

{ #category : #'as yet unclassified' }
Jugador >> tieneVidas [
    "Retorna true si el jugador aún tiene vidas"
    ^ vidas > 0
]

{ #category : #acciones }
Jugador >> usarPotenciador [
    | pot |
    pot := potenciadorPendiente.
    potenciadorPendiente := nil.
    ^ pot
]

{ #category : #accessing }
Jugador >> vidas [
    ^ vidas
]
