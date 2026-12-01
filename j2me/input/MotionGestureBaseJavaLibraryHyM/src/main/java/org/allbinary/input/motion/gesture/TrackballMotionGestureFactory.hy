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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TrackballMotionGestureFactory []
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
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (= TrackballMotionGestureFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv TrackballMotionGestureFactory.instance (TrackballMotionGestureFactory)))
    (return TrackballMotionGestureFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (__class__._init_fields self)
    (setv MAX (. (InputFactory.getInstance) MAX))
    (setv self.LEFT (MotionGestureInput (- MAX 26) "L Trackball"))
    (setv self.RIGHT (MotionGestureInput (- MAX 27) "R Trackball"))
    (setv self.UP (MotionGestureInput (- MAX 28) "Up Trackball"))
    (setv self.DOWN (MotionGestureInput (- MAX 29) "D Trackball"))
    None))

; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.logic.NullUtil import NullUtil
(defn _TrackballMotionGestureFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static TrackballMotionGestureFactory "instance" _TrackballMotionGestureFactory_instance)

