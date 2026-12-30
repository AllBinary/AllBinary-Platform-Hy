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
(import math)
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass MotionGestureRecognizer []
  (defn _init_fields [self]
    (import org.allbinary.graphics.Line [Line])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.math.J2SEMath [J2SEMath])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.j2seMath (J2SEMath.getInstance))
    (setv self.origin (. (PointFactory.getInstance) ZERO_ZERO))
    (setv self.previous self.origin)
    (setv self.intermediate self.origin)
    (setv self.line (Line self.origin self.origin))
    (when (not-in "motionGesturesHandler" (vars self))
      (setv self.motionGesturesHandler None))
    (when (not-in "movedMotionGesturesHandler" (vars self))
      (setv self.movedMotionGesturesHandler None))
    (when (not-in "scrolledMotionGesturesHandler" (vars self))
      (setv self.scrolledMotionGesturesHandler None))
    (when (not-in "motionEventCircularPool" (vars self))
      (setv self.motionEventCircularPool None))
    None)
  (defn __init__ [self #^ int id]
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (import org.allbinary.input.motion.gesture.observer.MotionEventCircularPool [MotionEventCircularPool])
    (import org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler [MovedMotionGesturesHandler])
    (import org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler [ScrolledMotionGesturesHandler])
    (import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (__class__._init_fields self)
    (setv self.motionEventCircularPool (MotionEventCircularPool.createPool id))
    (setv motionGesturesHandler (BasicEventHandler))
    (setv movedMotionGesturesHandler motionGesturesHandler)
    (setv scrolledMotionGesturesHandler motionGesturesHandler)
    (try
      (setv motionGesturesHandler (BasicMotionGesturesHandler.getInstance))
      (setv movedMotionGesturesHandler (MovedMotionGesturesHandler.getInstance))
      (setv scrolledMotionGesturesHandler (ScrolledMotionGesturesHandler.getInstance))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    (setv self.motionGesturesHandler motionGesturesHandler)
    (setv self.movedMotionGesturesHandler movedMotionGesturesHandler)
    (setv self.scrolledMotionGesturesHandler scrolledMotionGesturesHandler)
    None)
  (defn processPressedMotionEvent [self #^ GPoint current #^ int deviceId #^ int button]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (setv self.intermediate self.origin)
    (setv self.previous self.origin)
    (setv event (self.motionEventCircularPool.getInstance (. (TouchMotionGestureFactory.getInstance) PRESSED)))
    (event.setPreviousPoint self.previous)
    (event.setCurrentPoint current)
    (self.motionGesturesHandler.fireEvent event)
    (return True))
  (defn processReleasedMotionEvent [self #^ GPoint current #^ int deviceId #^ int button]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (setv event (self.motionEventCircularPool.getInstance (. (TouchMotionGestureFactory.getInstance) RELEASED)))
    (event.setPreviousPoint self.previous)
    (event.setCurrentPoint current)
    (self.motionGesturesHandler.fireEvent event)
    (return True))
  (defn processDraggedMotionEvent [self #^ GPoint current #^ int deviceId #^ int buttonMask]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration [MotionGestureConfiguration])
    (import org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory [MotionGestureConfigurationFactory])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (when (or (is self.previous self.origin) (is self.intermediate self.origin))
      (setv self.previous current)
      (setv self.intermediate current)
      (return))
    (self.line.setP1 self.previous)
    (self.line.setP2 current)
    (setv minimumMotionGesture (. (MotionGestureConfigurationFactory.getInstance) (getMinimumMotionGesture)))
    (when (and (< (self.j2seMath.abs (float (self.line.getDeltaX))) minimumMotionGesture) (< (self.j2seMath.abs (float (self.line.getDeltaY))) minimumMotionGesture))
      (setv self.intermediate current)
      (return))
    (setv gradient (self.line.getGradient))
    (setv absGradient (float (self.j2seMath.abs gradient)))
    (setv conf (MotionGestureConfigurationFactory.getInstance))
    (setv touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
    (setv newMotionGesture touchMotionGestureFactory.NO_MOTION)
    (setv diagonalToleranceHigher 12.0)
    (setv diagonalToleranceLower 12.0)
    (when (java_predicate conf "isDiagonalMotionGestureAllowed")
      (setv diagonalToleranceHigher (float (- 90 (conf.getDiagonalTolerance))))
      (setv diagonalToleranceLower (float (conf.getDiagonalTolerance))))
    (if (> absGradient (math.tan (math.radians diagonalToleranceHigher)))
      (if (> (self.line.getDeltaY) 0)
        (setv newMotionGesture touchMotionGestureFactory.UP)
        (setv newMotionGesture touchMotionGestureFactory.DOWN))
      (if (< absGradient (math.tan (math.radians diagonalToleranceLower)))
        (if (> (self.line.getDeltaX) 0)
          (setv newMotionGesture touchMotionGestureFactory.LEFT)
          (setv newMotionGesture touchMotionGestureFactory.RIGHT))
        (if (> gradient 0.0)
          (if (> (self.line.getDeltaX) 0)
            (setv newMotionGesture touchMotionGestureFactory.DIAGONAL_UP_LEFT)
            (setv newMotionGesture touchMotionGestureFactory.DIAGONAL_DOWN_RIGHT))
          (if (> (self.line.getDeltaX) 0)
            (setv newMotionGesture touchMotionGestureFactory.DIAGONAL_DOWN_LEFT)
            (setv newMotionGesture touchMotionGestureFactory.DIAGONAL_UP_RIGHT)))))
    (setv self.previous current)
    (setv self.intermediate current)
    (setv event (self.motionEventCircularPool.getInstance newMotionGesture))
    (event.setPreviousPoint self.previous)
    (event.setCurrentPoint current)
    (self.motionGesturesHandler.fireEvent event)
    (return))
  (defn processMovedMotionEvent [self #^ GPoint current #^ int deviceId #^ int button]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (setv event (self.motionEventCircularPool.getInstance (. (TouchMotionGestureFactory.getInstance) NO_MOTION)))
    (event.setPreviousPoint self.previous)
    (event.setCurrentPoint current)
    (self.movedMotionGesturesHandler.fireEvent event)
    (return True))
  (defn processScrolledMotionEvent [self #^ GPoint current #^ int deviceId #^ int button]
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.input.motion.gesture.observer.MotionGestureEvent [MotionGestureEvent])
    (setv touchMotionGestureFactory (TouchMotionGestureFactory.getInstance))
    (setv newMotionGesture touchMotionGestureFactory.NO_MOTION)
    (cond
      (> button 0)
        (setv newMotionGesture touchMotionGestureFactory.SCROLL_UP)
      (< button 0)
        (setv newMotionGesture touchMotionGestureFactory.SCROLL_DOWN))
    (setv event (self.motionEventCircularPool.getInstance newMotionGesture))
    (event.setPreviousPoint self.previous)
    (event.setCurrentPoint current)
    (self.scrolledMotionGesturesHandler.fireEvent event)
    (return True))
  (defn getMotionGesturesHandler [self]
    (import org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler [BasicMotionGesturesHandler])
    (return self.motionGesturesHandler)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.Line import Line
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.input.motion.gesture.configuration.MotionGestureConfiguration import MotionGestureConfiguration
; from org.allbinary.input.motion.gesture.configuration.MotionGestureConfigurationFactory import MotionGestureConfigurationFactory
; from org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler import BasicMotionGesturesHandler
; from org.allbinary.input.motion.gesture.observer.MotionEventCircularPool import MotionEventCircularPool
; from org.allbinary.input.motion.gesture.observer.MotionGestureEvent import MotionGestureEvent
; from org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler import MovedMotionGesturesHandler
; from org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler import ScrolledMotionGesturesHandler
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.J2SEMath import J2SEMath
; from org.allbinary.logic.util.event.handler.BasicEventHandler import BasicEventHandler
; from org.allbinary.string.CommonStrings import CommonStrings

