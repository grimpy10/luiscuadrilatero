"
rectanguloo
"
Class {
	#name : #Rectangulo,
	#superclass : #Figura,
	#instVars : [
		'base',
		'altura'
	],
	#category : #Cuadrilatero
}

{ #category : #accessing }
Rectangulo >> altura [
    ^ altura
]

{ #category : #accessing }
Rectangulo >> altura: unaAltura [
    altura := unaAltura.
    filas := unaAltura.
]

{ #category : #accessing }
Rectangulo >> base [
    ^ base

]

{ #category : #accessing }
Rectangulo >> base: unaBase [
    base := unaBase.
    columnas := unaBase.
]

{ #category : #acciones }
Rectangulo >> dibujarEn: unCanvas [
    | rect origenX origenY |
    origenX := unCanvas clipRect left.
    origenY := unCanvas clipRect top.
    rect := Rectangle
        origin: (origenX + x) @ (origenY + y)
        extent: (columnas * pasoMovimiento) @ (filas * pasoMovimiento).
    unCanvas fillRectangle: rect color: color.
    unCanvas frameRectangle: rect width: 2 color: Color black.

]

{ #category : #initialization }
Rectangulo >> initializeConBase: unaBase altura: unaAltura [
    super initialize.
    base := unaBase.
    altura := unaAltura.
    filas := unaAltura.
    columnas := unaBase.
    ^ self
]

{ #category : #accion }
Rectangulo >> rotar [
       | temp |
       temp := base.
       base := altura.
       altura := temp.
       filas := altura.
       columnas := base.
]
