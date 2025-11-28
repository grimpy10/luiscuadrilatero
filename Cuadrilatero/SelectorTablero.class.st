"
selcc
"
Class {
	#name : #SelectorTablero,
	#superclass : #Object,
	#instVars : [
		'tamanoElegido',
		'callbackJuego'
	],
	#category : #Cuadrilatero
}

{ #category : #acciones }
SelectorTablero >> elegirTamanoParaJuego: unJuego [
    | ventana panel boton10 boton12 boton14 |
    
    callbackJuego := unJuego.
    
    ventana := SystemWindow labelled: 'Seleccionar Tamaño del Tablero'.
    ventana model: self.
    
    panel := Morph new
        color: Color white;
        layoutPolicy: TableLayout new;
        listDirection: #topToBottom;
        cellPositioning: #center;
        hResizing: #spaceFill;
        vResizing: #spaceFill.
    
    boton10 := PluggableButtonMorph
        on: self
        getState: nil
        action: #seleccionarTamano10.
    boton10 label: '10x10'.
    boton10 color: Color lightBlue.
    
    boton12 := PluggableButtonMorph
        on: self
        getState: nil
        action: #seleccionarTamano12.
    boton12 label: '12x12'.
    boton12 color: Color lightGreen.
    
    boton14 := PluggableButtonMorph
        on: self
        getState: nil
        action: #seleccionarTamano14.
    boton14 label: '14x14'.
    boton14 color: Color lightYellow.
    
    panel addMorphBack: boton10.
    panel addMorphBack: boton12.
    panel addMorphBack: boton14.
    
    ventana addMorph: panel frame: (0@0 corner: 1@1).
    ventana openInWorld.
]

{ #category : #initialization }
SelectorTablero >> initialize [
    super initialize.
    tamanoElegido := nil.
    callbackJuego := nil.
]

{ #category : #acciones }
SelectorTablero >> seleccionarTamano10 [
    self seleccionarTamano: 10.
]

{ #category : #acciones }
SelectorTablero >> seleccionarTamano12 [
    self seleccionarTamano: 12.
]

{ #category : #acciones }
SelectorTablero >> seleccionarTamano14 [
    self seleccionarTamano: 14.
]

{ #category : #acciones }
SelectorTablero >> seleccionarTamano: tam [
    tamanoElegido := tam.
    callbackJuego ifNotNil: [
        callbackJuego continuarConTablero: tam ].
]
