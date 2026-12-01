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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AnalogInputBuilder []
  (setv #^ AnalogInputBuilder instance None)
  (defn [staticmethod] getInstance []
    (return AnalogInputBuilder.instance))
  (defn disable [self inputProcessorArray collidableDestroyableDamageableLayer]
    (import org.allbinary.game.layer.special.SpecialUpGameInputProcessor [SpecialUpGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialDownGameInputProcessor [SpecialDownGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialRightGameInputProcessor [SpecialRightGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialLeftGameInputProcessor [SpecialLeftGameInputProcessor])
    (import org.allbinary.game.layer.special.Special1GameInputProcessor [Special1GameInputProcessor])
    (import org.allbinary.game.layer.special.Special3GameInputProcessor [Special3GameInputProcessor])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (setv (get inputProcessorArray Canvas.UP) (SpecialUpGameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.DOWN) (SpecialDownGameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.RIGHT) (SpecialRightGameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.LEFT) (SpecialLeftGameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.KEY_NUM0) (Special1GameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.KEY_NUM5) (Special3GameInputProcessor collidableDestroyableDamageableLayer))
    None)
  (defn enable [self inputProcessorArray collidableDestroyableDamageableLayer]
    (import org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor [SpecialAnalogUpGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogDownGameInputProcessor [SpecialAnalogDownGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor [SpecialAnalogRightGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor [SpecialAnalogLeftGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor [SpecialAnalogLeftTriggerGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor [SpecialAnalogRightTriggerGameInputProcessor])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (setv (get inputProcessorArray Canvas.UP) (SpecialAnalogUpGameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.DOWN) (SpecialAnalogDownGameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.RIGHT) (SpecialAnalogRightGameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.LEFT) (SpecialAnalogLeftGameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.KEY_NUM0) (SpecialAnalogLeftTriggerGameInputProcessor collidableDestroyableDamageableLayer))
    (setv (get inputProcessorArray Canvas.KEY_NUM5) (SpecialAnalogRightTriggerGameInputProcessor collidableDestroyableDamageableLayer))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
(defn _AnalogInputBuilder_instance []
  (return (AnalogInputBuilder)))

(lazy_static AnalogInputBuilder "instance" _AnalogInputBuilder_instance)

