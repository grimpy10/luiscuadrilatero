"
cuadradoo
"
Class {
	#name : #Cuadrado,
	#superclass : #Figura,
	#instVars : [
		'lado'
	],
	#category : #Cuadrilatero
}

{ #category : #acciones }
Cuadrado >> dibujarEn: unCanvas [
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
Cuadrado >> initializeConLado: unLado [
    super initialize.
    lado := unLado.
    filas := unLado.
    columnas := unLado.
    ^ self
]

{ #category : #accessing }
Cuadrado >> lado [
    ^ lado
]

{ #category : #accessing }
Cuadrado >> lado: unLado [
    lado := unLado.
    filas := unLado.
    columnas := unLado.
]

{ #category : #accion }
Cuadrado >> rotar [
       ^ self
]
