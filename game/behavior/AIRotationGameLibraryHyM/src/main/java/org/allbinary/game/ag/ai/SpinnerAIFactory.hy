;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
; 
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
; 
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
; 
; Created By: Travis Berthelot
;  
; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import org.allbinary.game.ai.ArtificialIntelligenceInterfaceFactoryInterface [ArtificialIntelligenceInterfaceFactoryInterface])
(defclass SpinnerAIFactory [ArtificialIntelligenceInterfaceFactoryInterface]
  (defn getInstance [self hashtable ownerLayerInterface gameInput]
    (import org.allbinary.game.ag.ai.SpinnerAI [SpinnerAI])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.ai.ArtificialIntelligenceInterface [ArtificialIntelligenceInterface])
    (import org.allbinary.game.input.GameInput [GameInput])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv direction [Canvas.LEFT])
    (return (SpinnerAI direction ownerLayerInterface gameInput))))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.ai.ArtificialIntelligenceInterface import ArtificialIntelligenceInterface
; from org.allbinary.game.input.GameInput import GameInput
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.util.ABHashtable import ABHashtable

