"
celda

"
Class {
	#name : #Celda,
	#superclass : #Object,
	#instVars : [
		'ocupada',
		'jugador'
	],
	#category : #Cuadrilatero
}

{ #category : #'as yet unclassified' }
Celda >> estaOcupada [
    ^ ocupada
]

{ #category : #initialization }
Celda >> initialize [
    super initialize.
    ocupada := false.
    jugador := nil.
]

{ #category : #accessing }
Celda >> jugador [
    ^ jugador
]

{ #category : #'as yet unclassified' }
Celda >> liberar [
    ocupada := false.
    jugador := nil.
]

{ #category : #'as yet unclassified' }
Celda >> ocuparCon: unJugador [
    ocupada := true.
    jugador := unJugador.
]
