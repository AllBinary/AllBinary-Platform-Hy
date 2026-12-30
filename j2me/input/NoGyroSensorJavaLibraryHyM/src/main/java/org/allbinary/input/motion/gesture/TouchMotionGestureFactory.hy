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
; package org.allbinary.input.motion.gesture
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TouchMotionGestureFactory []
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
    (when (not-in "PRESSED" (vars self))
      (setv self.PRESSED None))
    (when (not-in "RELEASED" (vars self))
      (setv self.RELEASED None))
    (when (not-in "DIAGONAL_DOWN_RIGHT" (vars self))
      (setv self.DIAGONAL_DOWN_RIGHT None))
    (when (not-in "DIAGONAL_DOWN_LEFT" (vars self))
      (setv self.DIAGONAL_DOWN_LEFT None))
    (when (not-in "DIAGONAL_UP_RIGHT" (vars self))
      (setv self.DIAGONAL_UP_RIGHT None))
    (when (not-in "DIAGONAL_UP_LEFT" (vars self))
      (setv self.DIAGONAL_UP_LEFT None))
    (when (not-in "SCROLL_UP" (vars self))
      (setv self.SCROLL_UP None))
    (when (not-in "SCROLL_DOWN" (vars self))
      (setv self.SCROLL_DOWN None))
    (when (not-in "NO_MOTION" (vars self))
      (setv self.NO_MOTION None))
    (when (not-in "LAST_MOTION" (vars self))
      (setv self.LAST_MOTION None))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is TouchMotionGestureFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv TouchMotionGestureFactory.instance (TouchMotionGestureFactory)))
    (return TouchMotionGestureFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (__class__._init_fields self)
    (setv MAX (. (InputFactory.getInstance) MAX))
    (setv self.LEFT (MotionGestureInput (if (and (<= (setx _jw (- MAX 3)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Left Touch"))
    (setv self.RIGHT (MotionGestureInput (if (and (<= (setx _jw (- MAX 4)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Right Touch"))
    (setv self.UP (MotionGestureInput (if (and (<= (setx _jw (- MAX 5)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Up Touch"))
    (setv self.DOWN (MotionGestureInput (if (and (<= (setx _jw (- MAX 6)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Down Touch"))
    (setv self.PRESSED (MotionGestureInput (if (and (<= (setx _jw (- MAX 7)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Screen Press"))
    (setv self.RELEASED (MotionGestureInput (if (and (<= (setx _jw (- MAX 8)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Released"))
    (setv self.DIAGONAL_DOWN_RIGHT (MotionGestureInput (if (and (<= (setx _jw (- MAX 9)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Diagonal Dn R"))
    (setv self.DIAGONAL_DOWN_LEFT (MotionGestureInput (if (and (<= (setx _jw (- MAX 10)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Diagonal Dn L"))
    (setv self.DIAGONAL_UP_RIGHT (MotionGestureInput (if (and (<= (setx _jw (- MAX 11)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Diagonal Up R"))
    (setv self.DIAGONAL_UP_LEFT (MotionGestureInput (if (and (<= (setx _jw (- MAX 12)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Diagonal Up L"))
    (setv self.SCROLL_UP (MotionGestureInput (if (and (<= (setx _jw (- MAX 13)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Scroll Up"))
    (setv self.SCROLL_DOWN (MotionGestureInput (if (and (<= (setx _jw (- MAX 14)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Scroll Down"))
    (setv self.NO_MOTION (MotionGestureInput (if (and (<= (setx _jw (- MAX 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "No Motion"))
    (setv self.LAST_MOTION (MotionGestureInput (if (and (<= (setx _jw (- MAX 19)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) "Last Motion"))
    None))

; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.logic.NullUtil import NullUtil
(defn _TouchMotionGestureFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static TouchMotionGestureFactory "instance" _TouchMotionGestureFactory_instance)

