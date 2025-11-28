"
tabmorps
"
Class {
	#name : #TableroJuegoMorph,
	#superclass : #Morph,
	#instVars : [
		'juego',
		'figuraActual'
	],
	#category : #Cuadrilatero
}

{ #category : #acciones }
TableroJuegoMorph >> dibujarTablero: aCanvas [
    | tam celda rect colorCelda tamCelda origenX origenY |
    tam := juego tablero tamano.
    tamCelda := juego tablero tamañoCelda.
    origenX := self bounds left.
    origenY := self bounds top.
    
    1 to: tam do: [ :fila |
        1 to: tam do: [ :columna |
            celda := juego tablero celdaEn: fila columna: columna.
            rect := Rectangle
                origin: (origenX + ((columna - 1) * tamCelda)) @ (origenY + ((fila - 1) * tamCelda))
                extent: tamCelda @ tamCelda.
            
            colorCelda := celda estaOcupada
                ifTrue: [
                    (celda jugador = juego jugadores first)
                        ifTrue: [ Color red alpha: 0.5 ]
                        ifFalse: [ Color blue alpha: 0.5 ] ]
                ifFalse: [ Color white ].
            
            aCanvas fillRectangle: rect color: colorCelda.
            aCanvas frameRectangle: rect width: 1 color: Color black ] ].
]

{ #category : #drawing }
TableroJuegoMorph >> drawOn: aCanvas [
    super drawOn: aCanvas.
    juego ifNil: [ ^ self ].
    self dibujarTablero: aCanvas.
    (figuraActual notNil and: [ figuraActual modoColocacion ])
        ifTrue: [ figuraActual dibujarEn: aCanvas ].
]

{ #category : #accessing }
TableroJuegoMorph >> figuraActual: unaFigura [
    figuraActual := unaFigura.
]

{ #category : #'event handling' }
TableroJuegoMorph >> handlesKeyboard: evt [
    ^ true
]

{ #category : #initialization }
TableroJuegoMorph >> initialize [
    super initialize.
    self bounds: (0@0 extent: 500@500). 
    self color: Color white.
    figuraActual := nil.
    ^ self
]

{ #category : #accessing }
TableroJuegoMorph >> juego: unJuego [
    juego := unJuego.
]

{ #category : #'event handling' }
TableroJuegoMorph >> keyStroke: evento [
    (figuraActual isNil or: [ figuraActual modoColocacion not ])
        ifTrue: [ ^ self ].
    
    "Movimiento con flechas"
    evento keyCharacter = Character arrowUp ifTrue: [
        figuraActual moverArriba.
        self changed. 
        ^ self ].
    
    evento keyCharacter = Character arrowDown ifTrue: [
        figuraActual moverAbajo.
        self changed.
        ^ self ].
    
    evento keyCharacter = Character arrowLeft ifTrue: [
        figuraActual moverIzquierda.
        self changed.
        ^ self ].
    
    evento keyCharacter = Character arrowRight ifTrue: [
        figuraActual moverDerecha.
        self changed.
        ^ self ].
    
    "NUEVA FUNCIONALIDAD: Rotación con tecla 'R' o 'r'"
    (evento keyCharacter = $r or: [ evento keyCharacter = $R ]) ifTrue: [
        figuraActual rotar.
        self changed.
        ^ self ].
    
    "Confirmar con Enter"
    evento keyCharacter = Character cr ifTrue: [
        juego confirmarColocacionFigura.
        self changed. 
        ^ self ].
    
    "Cancelar con Escape"
    evento keyCharacter = Character escape ifTrue: [
        juego cancelarColocacionFigura.
        self changed.
        ^ self ].

]

{ #category : #testing }
TableroJuegoMorph >> wantsKeyboardFocus [
    ^ true

]
