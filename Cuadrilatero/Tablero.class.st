"
tabble
"
Class {
	#name : #Tablero,
	#superclass : #Object,
	#instVars : [
		'celdas',
		'tamano',
		'tamañoCelda'
	],
	#category : #Cuadrilatero
}

{ #category : #acciones }
Tablero >> calcularAreaDe: unJugador [
    | area |
    area := 0.
    1 to: tamano do: [ :fila |
        1 to: tamano do: [ :columna |
            | celda |
            celda := self celdaEn: fila columna: columna.
            (celda estaOcupada and: [ celda jugador = unJugador ])
                ifTrue: [ area := area + 1 ] ] ].
    ^ area
]

{ #category : #acciones }
Tablero >> celdaEn: fila columna: columna [
    ^ (celdas at: fila) at: columna
]

{ #category : #initialization }
Tablero >> initializeConTamano: unTamano [
    tamano := unTamano.
    tamañoCelda := 30.
    celdas := Array new: tamano.
    1 to: tamano do: [ :r |
        celdas at: r put: (Array new: tamano).
        1 to: tamano do: [ :c |
            (celdas at: r) at: c put: Celda new ] ].
    ^ self
]

{ #category : #acciones }
Tablero >> insertarFigura: unaFigura paraJugador: unJugador enFila: fila columna: columna [
    | puedoInsertar celda |
    puedoInsertar := self puedoInsertarFigura: unaFigura enFila: fila columna: columna.
    puedoInsertar ifFalse: [ ^ false ].
    
    fila to: (fila + (unaFigura filas) - 1) do: [ :f |
        columna to: (columna + (unaFigura columnas) - 1) do: [ :c |
            celda := self celdaEn: f columna: c.
            celda ocuparCon: unJugador ] ].
    ^ true
]

{ #category : #acciones }
Tablero >> puedoInsertarFigura: unaFigura enFila: fila columna: columna [
    | filaFinal columnaFinal celda |
    filaFinal := fila + (unaFigura filas) - 1.
    columnaFinal := columna + (unaFigura columnas) - 1.
    
    (filaFinal > tamano or: [ columnaFinal > tamano ]) ifTrue: [ ^ false ].
    (fila < 1 or: [ columna < 1 ]) ifTrue: [ ^ false ].
    
    fila to: filaFinal do: [ :f |
        columna to: columnaFinal do: [ :c |
            celda := self celdaEn: f columna: c.
            celda estaOcupada ifTrue: [ ^ false ] ] ].
    ^ true
]

{ #category : #accessing }
Tablero >> tamano [
    ^ tamano
]

{ #category : #accessing }
Tablero >> tamañoCelda [
    ^ tamañoCelda

]
