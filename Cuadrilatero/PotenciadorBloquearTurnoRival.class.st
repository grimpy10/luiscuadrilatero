"
bloqq
"
Class {
	#name : #PotenciadorBloquearTurnoRival,
	#superclass : #Potenciador,
	#category : #Cuadrilatero
}

{ #category : #acciones }
PotenciadorBloquearTurnoRival >> aplicarEn: juego para: jugador [
    juego bloquearRivalDe: jugador.
]
