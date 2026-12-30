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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FrameUtil []
  (setv #^ FrameUtil instance None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return FrameUtil.instance))
  (defn __init__ [self]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    None)
  (defn getFrameForAngle [self #^ int angle #^ int angleIncrement]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (java_idiv (self.adjustAngleToFrameAngle angle) angleIncrement)))
  (defn getFrameAngle [self #^ int frame #^ int angleIncrement]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv frameAngle (if (and (<= (setx _jw (- (* angleIncrement frame) 90)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (return (self.adjustAngleToFrameAngle frameAngle)))
  (defn adjustAngleToFrameAngle [self #^ int currentAngle]
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv angleFactory (AngleFactory.getInstance))
    (when (> currentAngle 359)
      (setv currentAngle (if (and (<= (setx _jw (- currentAngle angleFactory.TOTAL_ANGLE)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (while (> currentAngle 359)
        (setv currentAngle (if (and (<= (setx _jw (- currentAngle angleFactory.TOTAL_ANGLE)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (when (< currentAngle 0)
      (setv currentAngle (if (and (<= (setx _jw (+ currentAngle angleFactory.TOTAL_ANGLE)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (while (< currentAngle 0)
        (setv currentAngle (if (and (<= (setx _jw (+ currentAngle angleFactory.TOTAL_ANGLE)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (return currentAngle)))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
(defn _FrameUtil_instance []
  (return (FrameUtil)))

(lazy_static FrameUtil "instance" _FrameUtil_instance)

