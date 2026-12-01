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
; package org.allbinary.input.motion.gesture.observer
(import __future__ [annotations])
(import threading)
(defclass MotionEventCircularPool []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.input.motion.gesture.TouchMotionGestureFactory [TouchMotionGestureFactory])
    (import org.allbinary.logic.util.event.AllBinaryEventCircularPool [AllBinaryEventCircularPool])
    (setv self.MIN (. (TouchMotionGestureFactory.getInstance) LAST_MOTION (getId)))
    (setv self.eventPool (AllBinaryEventCircularPool (- (. (InputFactory.getInstance) MAX) 1 self.MIN)))
    None)
  (defn [staticmethod] createPool [id]
    (return (MotionEventCircularPool id)))
  (defn __init__ [self id]
    (import org.allbinary.input.motion.gesture.observer.MotionEventFactory [MotionEventFactory])
    (__class__._init_fields self)
    (self.eventPool.initAllBinaryEventCircularPool (MotionEventFactory self.eventPool id))
    None)
  (defn getInstance [self motionGestureInput]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getInstance_unlocked") (__get__ self __class__)) motionGestureInput)))
    None)
  (defn _getInstance_unlocked [self motionGestureInput]
    (import org.allbinary.input.motion.gesture.MotionGestureInput [MotionGestureInput])
    (return (self.eventPool.getInstance (- (motionGestureInput.getId) self.MIN)))))

; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.input.motion.gesture.MotionGestureInput import MotionGestureInput
; from org.allbinary.input.motion.gesture.TouchMotionGestureFactory import TouchMotionGestureFactory
; from org.allbinary.logic.util.event.AllBinaryEventCircularPool import AllBinaryEventCircularPool

