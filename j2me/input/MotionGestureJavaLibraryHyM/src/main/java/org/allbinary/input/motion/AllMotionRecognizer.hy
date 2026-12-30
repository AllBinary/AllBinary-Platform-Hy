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
(defclass [java_inherited_overloads] AllMotionRecognizer [MotionRecognizer]
  (setv #^ int index 0)
  (setv #^ GPointCircularPool pointCircularPool None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "motionGestureRecognizer" None))
    (. (vars self) (setdefault "touchButtonProcessing" False))
    (. (vars self) (setdefault "touchButtonRecognizer" None))
    (. (vars self) (setdefault "id" 0))
    (. (vars self) (setdefault "lastX" 0))
    (. (vars self) (setdefault "lastY" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "motionGestureRecognizer" (vars self))
      (setv self.motionGestureRecognizer None))
    (setv self.touchButtonProcessing False)
    (when (not-in "touchButtonRecognizer" (vars self))
      (setv self.touchButtonRecognizer None))
    (when (not-in "id" (vars self))
      (setv self.id 0))
    (when (not-in "lastX" (vars self))
      (setv self.lastX 0))
    (when (not-in "lastY" (vars self))
      (setv self.lastY 0))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.input.motion.button.TouchButtonRecognizer [TouchButtonRecognizer])
    (import org.allbinary.input.motion.gesture.MotionGestureRecognizer [MotionGestureRecognizer])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.id (or (setattr AllMotionRecognizer "index" (if (< (setx _jo1 AllMotionRecognizer.index) 1073741823) (+ _jo1 1) (if (!= _jo1 2147483647) (+ _jo1 1) (- 2147483648)))) _jo1))
    (setv self.motionGestureRecognizer (MotionGestureRecognizer self.id))
    (setv self.touchButtonRecognizer (TouchButtonRecognizer))
    None)
  (defn processStartMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (when (self.touchButtonRecognizer.pressTouchButtonInput x y deviceId)
      (setv self.touchButtonProcessing True))
    (when (not self.touchButtonProcessing)
      (setv point (AllMotionRecognizer.pointCircularPool.getNextInstance))
      (point.setX x)
      (point.setY y)
      (self.motionGestureRecognizer.processPressedMotionEvent point deviceId modifiers))
    None)
  (defn processEndMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (when (self.touchButtonRecognizer.releaseTouchButtonInput x y deviceId)
      None)
    (when (not self.touchButtonProcessing)
      (setv point (AllMotionRecognizer.pointCircularPool.getNextInstance))
      (point.setX x)
      (point.setY y)
      (self.motionGestureRecognizer.processReleasedMotionEvent point deviceId modifiers))
    (when self.touchButtonProcessing
      (setv self.touchButtonProcessing False))
    None)
  (defn processDraggedMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (when self.touchButtonProcessing
      (self.touchButtonRecognizer.pressTouchButtonInput x y deviceId))
    (when (not self.touchButtonProcessing)
      (setv point (AllMotionRecognizer.pointCircularPool.getNextInstance))
      (point.setX x)
      (point.setY y)
      (self.motionGestureRecognizer.processDraggedMotionEvent point deviceId modifiers))
    None)
  (defn processMovedMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (when (or (!= x self.lastX) (!= y self.lastY))
      (setv self.lastX x)
      (setv self.lastY y)
      (setv point (AllMotionRecognizer.pointCircularPool.getNextInstance))
      (point.setX x)
      (point.setY y)
      (self.motionGestureRecognizer.processMovedMotionEvent point deviceId modifiers))
    None)
  (defn processScrolledMotionEvent [self #^ int x #^ int y #^ int deviceId #^ int modifiers]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (setv point (AllMotionRecognizer.pointCircularPool.getNextInstance))
    (point.setX x)
    (point.setY y)
    (self.motionGestureRecognizer.processScrolledMotionEvent point deviceId modifiers)
    None)
  (defn getMotionGestureRecognizer [self]
    (import org.allbinary.input.motion.gesture.MotionGestureRecognizer [MotionGestureRecognizer])
    (return self.motionGestureRecognizer)))

; from org.allbinary.graphics.CustomGPoint import CustomGPoint
; from org.allbinary.graphics.GPointCircularPool import GPointCircularPool
; from org.allbinary.input.motion.button.TouchButtonRecognizer import TouchButtonRecognizer
; from org.allbinary.input.motion.gesture.MotionGestureRecognizer import MotionGestureRecognizer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _AllMotionRecognizer_pointCircularPool []
  (import org.allbinary.graphics.GPointCircularPool [GPointCircularPool])
  (return (GPointCircularPool 40)))

(lazy_static AllMotionRecognizer "pointCircularPool" _AllMotionRecognizer_pointCircularPool)

