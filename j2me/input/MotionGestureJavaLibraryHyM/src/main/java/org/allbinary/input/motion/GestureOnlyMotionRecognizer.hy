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
; package org.allbinary.input.motion
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.motion.MotionRecognizer [MotionRecognizer])
(defclass [java_inherited_overloads] GestureOnlyMotionRecognizer [MotionRecognizer]
  (setv #^ int index 0)
  (setv #^ GPointCircularPool pointCircularPool None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "motionGestureRecognizer" None))
    (. (vars self) (setdefault "id" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "motionGestureRecognizer" (vars self))
      (setv self.motionGestureRecognizer None))
    (when (not-in "id" (vars self))
      (setv self.id 0))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.motion.gesture.MotionGestureRecognizer [MotionGestureRecognizer])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.id (or (setattr GestureOnlyMotionRecognizer "index" (if (< (setx _jo1 GestureOnlyMotionRecognizer.index) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1))
    (setv self.motionGestureRecognizer (MotionGestureRecognizer self.id))
    None)
  (defn processStartMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (setv point (GestureOnlyMotionRecognizer.pointCircularPool.getNextInstance))
    (point.setX x)
    (point.setY y)
    (self.motionGestureRecognizer.processPressedMotionEvent point deviceId modifiers)
    None)
  (defn processEndMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (setv point (GestureOnlyMotionRecognizer.pointCircularPool.getNextInstance))
    (point.setX x)
    (point.setY y)
    (self.motionGestureRecognizer.processReleasedMotionEvent point deviceId modifiers)
    None)
  (defn processDraggedMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (setv point (GestureOnlyMotionRecognizer.pointCircularPool.getNextInstance))
    (point.setX x)
    (point.setY y)
    (self.motionGestureRecognizer.processDraggedMotionEvent point deviceId modifiers)
    None))

; from org.allbinary.graphics.CustomGPoint import CustomGPoint
; from org.allbinary.graphics.GPointCircularPool import GPointCircularPool
; from org.allbinary.input.motion.gesture.MotionGestureRecognizer import MotionGestureRecognizer
(defn _GestureOnlyMotionRecognizer_pointCircularPool []
  (import org.allbinary.graphics.GPointCircularPool [GPointCircularPool])
  (return (GPointCircularPool 40)))

(lazy_static GestureOnlyMotionRecognizer "pointCircularPool" _GestureOnlyMotionRecognizer_pointCircularPool)

