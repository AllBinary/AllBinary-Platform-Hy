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
(defclass MirrorMotionGestureEventUtil []
  (setv #^ MirrorMotionGestureEventUtil instance None)
  (defn _init_fields [self]
    (when (not-in "motionEventCircularPool" (vars self))
      (setv self.motionEventCircularPool None))
    None)
  (defn __init__ [self]
    (import org.allbinary.input.motion.gesture.observer.MotionEventCircularPool [MotionEventCircularPool])
    (__class__._init_fields self)
    (setv self.motionEventCircularPool (MotionEventCircularPool.createPool 2147483647))
    None)
  (defn mirrorVerticle [self #^ MotionGestureEvent motionGestureEvent #^ int halfWidth]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (setv event (self.motionEventCircularPool.getInstance (motionGestureEvent.getMotionGesture)))
    (setv previousNewX (self.getNewX (. (motionGestureEvent.getPreviousPoint) (getX)) halfWidth))
    (setv currentNewX (self.getNewX (. (motionGestureEvent.getCurrentPoint) (getX)) halfWidth))
    (setv pointFactory (PointFactory.getInstance))
    (setv mirroredPreviousPoint (pointFactory.createXY previousNewX (. (motionGestureEvent.getPreviousPoint) (getY))))
    (setv mirroredCurrentPoint (pointFactory.createXY currentNewX (. (motionGestureEvent.getCurrentPoint) (getY))))
    (event.setPreviousPoint mirroredPreviousPoint)
    (event.setCurrentPoint mirroredCurrentPoint)
    (return event))
  (defn getNewX [self #^ int x #^ int halfWidth]
    (setv newX 0)
    (if (> x halfWidth)
      (setv newX (if (and (<= (setx _jw (- halfWidth (- x halfWidth))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv newX (if (and (<= (setx _jw (+ halfWidth (- halfWidth x))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (return newX))
  (defn [staticmethod] getInstance []
    (return MirrorMotionGestureEventUtil.instance)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.input.motion.gesture.observer.MotionEventCircularPool import MotionEventCircularPool
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
(defn _MirrorMotionGestureEventUtil_instance []
  (return (MirrorMotionGestureEventUtil)))

(lazy_static MirrorMotionGestureEventUtil "instance" _MirrorMotionGestureEventUtil_instance)

