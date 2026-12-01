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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] BasicMotionGesturesHandler [BasicEventHandler]
  (setv #^ BasicMotionGesturesHandler SINGLETON None)
  (defn [staticmethod] getInstance []
    (return BasicMotionGesturesHandler.SINGLETON))
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn process [self eventObject eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv baseMotionGestureEventListener eventListenerInterface)
    (baseMotionGestureEventListener.onMotionGestureEvent eventObject)
    None))

; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
(defn _BasicMotionGesturesHandler_SINGLETON []
  (return (BasicMotionGesturesHandler)))

(lazy_static BasicMotionGesturesHandler "SINGLETON" _BasicMotionGesturesHandler_SINGLETON)

