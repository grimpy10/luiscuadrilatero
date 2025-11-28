"
dado
"
Class {
	#name : #Dado,
	#superclass : #Object,
	#instVars : [
		'caras'
	],
	#category : #Cuadrilatero
}

{ #category : #initialization }
Dado >> initializeConCaras: numeroCaras [
    caras := numeroCaras.
    ^ self
]

{ #category : #acciones }
Dado >> tirar [
    ^ (1 to: caras) atRandom
]
