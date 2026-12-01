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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
; Java interface
(defclass [java_inherited_overloads] BaseMotionGestureEventListener [EventListenerInterface]
  (defn onMotionGestureEvent [self motionGestureEvent]
    (raise (NotImplementedError)))
  (defn onScrolledMotionGestureEvent [self motionGestureEvent]
    (raise (NotImplementedError))))


