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
; package org.allbinary.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass AngleIncrementInfo []
  (setv #^ str INCREMENT "Inc: ")
  (defn _init_fields [self]
    (when (not-in "angleIncrement" (vars self))
      (setv self.angleIncrement 0))
    (when (not-in "DOWN_FRAME" (vars self))
      (setv self.DOWN_FRAME None))
    (when (not-in "UP_FRAME" (vars self))
      (setv self.UP_FRAME None))
    (when (not-in "LEFT_FRAME" (vars self))
      (setv self.LEFT_FRAME None))
    (when (not-in "RIGHT_FRAME" (vars self))
      (setv self.RIGHT_FRAME None))
    (setv self.frameUtil (FrameUtil.getInstance))
    None)
  (defn __init__ [self #^ int angleIncrement]
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.angleIncrement angleIncrement)
    (setv angleFactory (AngleFactory.getInstance))
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv self.DOWN_FRAME (smallIntegerSingletonFactory.getAt (java_divide (angleFactory.DOWN.getValue) self.angleIncrement)))
    (setv self.UP_FRAME (smallIntegerSingletonFactory.getAt (int (angleFactory.UP.getValue))))
    (setv self.LEFT_FRAME (smallIntegerSingletonFactory.getAt (java_divide (angleFactory.LEFT.getValue) self.angleIncrement)))
    (setv self.RIGHT_FRAME (smallIntegerSingletonFactory.getAt (java_divide (angleFactory.RIGHT.getValue) self.angleIncrement)))
    None)
  (defn getFrameAngle [self #^ int frame]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (self.frameUtil.getFrameAngle frame self.angleIncrement)))
  (defn getAngleIncrement [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.angleIncrement))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (str (. (StringMaker) (append AngleIncrementInfo.INCREMENT) (appendshort self.angleIncrement)))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn getClosestGeneralDirection [self #^ int angle]
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv closestDirection (. (SmallIntegerSingletonFactory.getInstance) (getAt 360)))
    (when (< (if (and (<= (setx _jw (- (int self.UP_FRAME) angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- (int closestDirection) angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv closestDirection self.UP_FRAME))
    (when (< (if (and (<= (setx _jw (- (int self.DOWN_FRAME) angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- (int closestDirection) angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv closestDirection self.DOWN_FRAME))
    (when (< (if (and (<= (setx _jw (- (int self.LEFT_FRAME) angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- (int closestDirection) angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv closestDirection self.LEFT_FRAME))
    (when (< (if (and (<= (setx _jw (- (int self.RIGHT_FRAME) angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- (int closestDirection) angle)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv closestDirection self.RIGHT_FRAME))
    (return (int closestDirection))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from jsinterop.annotations.JsProperty import JsProperty
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
(import org.allbinary.math.FrameUtil [FrameUtil])

