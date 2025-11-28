"
figuraa
"
Class {
	#name : #Figura,
	#superclass : #Object,
	#instVars : [
		'x',
		'y',
		'filas',
		'columnas',
		'color',
		'modoColocacion',
		'pasoMovimiento'
	],
	#category : #Cuadrilatero
}

{ #category : #acciones }
Figura >> activarModoColocacion [
    modoColocacion := true.
]

{ #category : #accessing }
Figura >> area [
    ^ filas * columnas
]

{ #category : #accessing }
Figura >> color: unColor [
    color := unColor
]

{ #category : #accessing }
Figura >> columnas [
    ^ columnas
]

{ #category : #acciones }
Figura >> desactivarModoColocacion [
    modoColocacion := false.
]

{ #category : #acciones }
Figura >> dibujarEn: unCanvas [
    self subclassResponsibility
]

{ #category : #acciones }
Figura >> esCuadrado [
    ^ filas = columnas
]

{ #category : #acciones }
Figura >> esRectangulo [
    ^ filas ~= columnas
]

{ #category : #accessing }
Figura >> filas [
    ^ filas
]

{ #category : #initialization }
Figura >> initialize [
    super initialize.
    x := 0.
    y := 0.
    filas := 1.
    columnas := 1.
    color := Color gray.
    modoColocacion := false.
    pasoMovimiento := 30.
    ^ self
]

{ #category : #accessing }
Figura >> modoColocacion [
    ^ modoColocacion
]

{ #category : #acciones }
Figura >> moverAbajo [
    y := y + pasoMovimiento.
]

{ #category : #acciones }
Figura >> moverArriba [
    y := (y - pasoMovimiento) max: 0.
]

{ #category : #acciones }
Figura >> moverDerecha [
    x := x + pasoMovimiento.
]

{ #category : #acciones }
Figura >> moverIzquierda [
    x := (x - pasoMovimiento) max: 0.
]

{ #category : #acciones }
Figura >> obtenerColumnaEnTablero: tablero [
    ^ ((x / (tablero tamañoCelda)) truncated) + 1
]

{ #category : #acciones }
Figura >> obtenerFilaEnTablero: tablero [
    ^ ((y / (tablero tamañoCelda)) truncated) + 1
]

{ #category : #accessing }
Figura >> pasoMovimiento: paso [
    pasoMovimiento := paso
]

{ #category : #accion }
Figura >> rotar [
       | temp |
       temp := filas.
       filas := columnas.
       columnas := temp.
]

{ #category : #accessing }
Figura >> x [
    ^ x

]

{ #category : #accessing }
Figura >> x: unX [
    x := unX
]

{ #category : #accessing }
Figura >> y [
    ^ y
]

{ #category : #accessing }
Figura >> y: unY [
    y := unY

]
