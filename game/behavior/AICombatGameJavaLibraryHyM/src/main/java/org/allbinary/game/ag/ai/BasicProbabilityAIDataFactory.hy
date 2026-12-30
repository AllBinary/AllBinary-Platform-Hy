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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicProbabilityAIDataFactory []
  (defn getInstance [self]
    (import org.allbinary.game.ag.ai.InputProbability [InputProbability])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.time.NoTimeDelayHelper [NoTimeDelayHelper])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv likelyhoodIntegerArray (lfor _ (range (- (& (+ Canvas.KEY_NUM9 1 0x80000000) 0xffffffff) 0x80000000)) (* [None] 2)))
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (. (get likelyhoodIntegerArray Canvas.UP) (__setitem__ 0 (smallIntegerSingletonFactory.getAt 0)))
    (. (get likelyhoodIntegerArray Canvas.UP) (__setitem__ 1 (smallIntegerSingletonFactory.getAt 10)))
    (. (get likelyhoodIntegerArray Canvas.DOWN) (__setitem__ 0 (smallIntegerSingletonFactory.getAt 10)))
    (. (get likelyhoodIntegerArray Canvas.DOWN) (__setitem__ 1 (smallIntegerSingletonFactory.getAt 14)))
    (. (get likelyhoodIntegerArray Canvas.LEFT) (__setitem__ 0 (smallIntegerSingletonFactory.getAt 14)))
    (. (get likelyhoodIntegerArray Canvas.LEFT) (__setitem__ 1 (smallIntegerSingletonFactory.getAt 18)))
    (. (get likelyhoodIntegerArray Canvas.RIGHT) (__setitem__ 0 (smallIntegerSingletonFactory.getAt 18)))
    (. (get likelyhoodIntegerArray Canvas.RIGHT) (__setitem__ 1 (smallIntegerSingletonFactory.getAt 22)))
    (. (get likelyhoodIntegerArray Canvas.KEY_NUM7) (__setitem__ 0 (smallIntegerSingletonFactory.getAt 22)))
    (. (get likelyhoodIntegerArray Canvas.KEY_NUM7) (__setitem__ 1 (smallIntegerSingletonFactory.getAt 26)))
    (. (get likelyhoodIntegerArray Canvas.KEY_NUM9) (__setitem__ 0 (smallIntegerSingletonFactory.getAt 26)))
    (. (get likelyhoodIntegerArray Canvas.KEY_NUM9) (__setitem__ 1 (smallIntegerSingletonFactory.getAt 30)))
    (. (get likelyhoodIntegerArray Canvas.KEY_NUM1) (__setitem__ 0 (smallIntegerSingletonFactory.getAt 30)))
    (. (get likelyhoodIntegerArray Canvas.KEY_NUM1) (__setitem__ 1 (smallIntegerSingletonFactory.getAt 40)))
    (setv repeatLikelyhoodIntegerArray (* [None] (- (& (+ Canvas.KEY_NUM9 1 0x80000000) 0xffffffff) 0x80000000)))
    (repeatLikelyhoodIntegerArray.__setitem__ Canvas.UP (smallIntegerSingletonFactory.getAt 0))
    (repeatLikelyhoodIntegerArray.__setitem__ Canvas.DOWN (smallIntegerSingletonFactory.getAt 0))
    (repeatLikelyhoodIntegerArray.__setitem__ Canvas.LEFT (smallIntegerSingletonFactory.getAt 0))
    (repeatLikelyhoodIntegerArray.__setitem__ Canvas.RIGHT (smallIntegerSingletonFactory.getAt 0))
    (repeatLikelyhoodIntegerArray.__setitem__ Canvas.KEY_NUM7 (smallIntegerSingletonFactory.getAt 0))
    (repeatLikelyhoodIntegerArray.__setitem__ Canvas.KEY_NUM9 (smallIntegerSingletonFactory.getAt 0))
    (repeatLikelyhoodIntegerArray.__setitem__ Canvas.KEY_NUM1 (smallIntegerSingletonFactory.getAt 10))
    (setv inputProbability (InputProbability likelyhoodIntegerArray repeatLikelyhoodIntegerArray 42 NoTimeDelayHelper.SINGLETON))
    (return (inputProbability.toHashtable))))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.time.NoTimeDelayHelper import NoTimeDelayHelper
; from org.allbinary.util.ABHashtable import ABHashtable

