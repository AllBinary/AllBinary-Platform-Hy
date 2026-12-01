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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FrameUtil []
  (setv #^ FrameUtil instance None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return FrameUtil.instance))
  (defn __init__ [self]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    None)
  (defn getFrameForAngle [self angle angleIncrement]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (int (/ (self.adjustAngleToFrameAngle angle) angleIncrement))))
  (defn getFrameAngle [self frame angleIncrement]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv frameAngle (- (* angleIncrement frame) 90))
    (return (self.adjustAngleToFrameAngle frameAngle)))
  (defn adjustAngleToFrameAngle [self currentAngle]
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv angleFactory (AngleFactory.getInstance))
    (when (> currentAngle 359)
      (setv currentAngle (- currentAngle angleFactory.TOTAL_ANGLE))
      (while (> currentAngle 359)
        (setv currentAngle (- currentAngle angleFactory.TOTAL_ANGLE))))
    (when (< currentAngle 0)
      (setv currentAngle (+ currentAngle angleFactory.TOTAL_ANGLE))
      (while (< currentAngle 0)
        (setv currentAngle (+ currentAngle angleFactory.TOTAL_ANGLE))))
    (return currentAngle)))

; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
(defn _FrameUtil_instance []
  (return (FrameUtil)))

(lazy_static FrameUtil "instance" _FrameUtil_instance)

