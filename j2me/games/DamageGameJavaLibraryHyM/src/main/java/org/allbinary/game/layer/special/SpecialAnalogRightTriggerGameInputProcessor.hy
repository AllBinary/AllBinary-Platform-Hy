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
; package org.allbinary.game.layer.special
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.layer.special.SpecialGameInputProcessor [SpecialGameInputProcessor])
(defclass [java_inherited_overloads] SpecialAnalogRightTriggerGameInputProcessor [SpecialGameInputProcessor]
  (defn __init__ [self collidableDestroyableDamageableLayer]
    (. (super) (__init__ collidableDestroyableDamageableLayer))
    None)
  (defn processAnalog [self allbinaryLayerManager gameKeyEvent yAnalogValue]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (self.collidableDestroyableDamageableLayer.rightTrigger allbinaryLayerManager gameKeyEvent yAnalogValue)
    None))

; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager

