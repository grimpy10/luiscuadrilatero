"
potee
"
Class {
	#name : #Potenciador,
	#superclass : #Object,
	#instVars : [
		'numeroAsignado'
	],
	#category : #Cuadrilatero
}

{ #category : #acciones }
Potenciador >> aplicarEn: juego para: jugador [
    self subclassResponsibility
]

{ #category : #initialization }
Potenciador >> initializeConNumero: num [
    numeroAsignado := num.
    ^ self
]

{ #category : #accessing }
Potenciador >> numeroAsignado [
    ^ numeroAsignado
]
