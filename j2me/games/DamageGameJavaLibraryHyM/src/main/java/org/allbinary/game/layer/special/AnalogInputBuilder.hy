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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AnalogInputBuilder []
  (setv #^ AnalogInputBuilder instance None)
  (defn [staticmethod] getInstance []
    (return AnalogInputBuilder.instance))
  (defn disable [self #^ (get list GameInputProcessor) inputProcessorArray #^ CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer]
    (import org.allbinary.game.layer.special.SpecialUpGameInputProcessor [SpecialUpGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialDownGameInputProcessor [SpecialDownGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialRightGameInputProcessor [SpecialRightGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialLeftGameInputProcessor [SpecialLeftGameInputProcessor])
    (import org.allbinary.game.layer.special.Special1GameInputProcessor [Special1GameInputProcessor])
    (import org.allbinary.game.layer.special.Special3GameInputProcessor [Special3GameInputProcessor])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (inputProcessorArray.__setitem__ Canvas.UP (SpecialUpGameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.DOWN (SpecialDownGameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.RIGHT (SpecialRightGameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.LEFT (SpecialLeftGameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.KEY_NUM0 (Special1GameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.KEY_NUM5 (Special3GameInputProcessor collidableDestroyableDamageableLayer))
    None)
  (defn enable [self #^ (get list GameInputProcessor) inputProcessorArray #^ CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer]
    (import org.allbinary.game.layer.special.SpecialAnalogUpGameInputProcessor [SpecialAnalogUpGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogDownGameInputProcessor [SpecialAnalogDownGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogRightGameInputProcessor [SpecialAnalogRightGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogLeftGameInputProcessor [SpecialAnalogLeftGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogLeftTriggerGameInputProcessor [SpecialAnalogLeftTriggerGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialAnalogRightTriggerGameInputProcessor [SpecialAnalogRightTriggerGameInputProcessor])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (inputProcessorArray.__setitem__ Canvas.UP (SpecialAnalogUpGameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.DOWN (SpecialAnalogDownGameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.RIGHT (SpecialAnalogRightGameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.LEFT (SpecialAnalogLeftGameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.KEY_NUM0 (SpecialAnalogLeftTriggerGameInputProcessor collidableDestroyableDamageableLayer))
    (inputProcessorArray.__setitem__ Canvas.KEY_NUM5 (SpecialAnalogRightTriggerGameInputProcessor collidableDestroyableDamageableLayer))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
(defn _AnalogInputBuilder_instance []
  (return (AnalogInputBuilder)))

(lazy_static AnalogInputBuilder "instance" _AnalogInputBuilder_instance)

