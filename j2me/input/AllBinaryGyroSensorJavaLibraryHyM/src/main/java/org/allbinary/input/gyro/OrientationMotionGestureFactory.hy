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
; package org.allbinary.input.gyro
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OrientationMotionGestureFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (when (not-in "LEFT" (vars self))
      (setv self.LEFT None))
    (when (not-in "RIGHT" (vars self))
      (setv self.RIGHT None))
    (when (not-in "UP" (vars self))
      (setv self.UP None))
    (when (not-in "DOWN" (vars self))
      (setv self.DOWN None))
    (when (not-in "ROLL_LEFT" (vars self))
      (setv self.ROLL_LEFT None))
    (when (not-in "ROLL_RIGHT" (vars self))
      (setv self.ROLL_RIGHT None))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is OrientationMotionGestureFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv OrientationMotionGestureFactory.instance (OrientationMotionGestureFactory)))
    (return OrientationMotionGestureFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (__class__._init_fields self)
    (setv MAX (. (InputFactory.getInstance) MAX))
    (setv self.LEFT (MotionGestureInput (if (and (<= (setx _jw (- MAX 20)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Left Orient"))
    (setv self.RIGHT (MotionGestureInput (if (and (<= (setx _jw (- MAX 21)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Right Orient"))
    (setv self.UP (MotionGestureInput (if (and (<= (setx _jw (- MAX 22)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Up Orient"))
    (setv self.DOWN (MotionGestureInput (if (and (<= (setx _jw (- MAX 23)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Down Orient"))
    (setv self.ROLL_LEFT (MotionGestureInput (if (and (<= (setx _jw (- MAX 24)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Roll Left"))
    (setv self.ROLL_RIGHT (MotionGestureInput (if (and (<= (setx _jw (- MAX 25)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Roll Right"))
    None))

; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.logic.NullUtil import NullUtil
(defn _OrientationMotionGestureFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static OrientationMotionGestureFactory "instance" _OrientationMotionGestureFactory_instance)

