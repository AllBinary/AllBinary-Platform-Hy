; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
;  
; By agreeing to this license you and any business entity you represent are 
; legally bound to the AllBinary Open License Version 1 legal agreement. 
;  
; You may obtain the AllBinary Open License Version 1 legal agreement from 
; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;  
; Created By: Travis Berthelot  
; Generated Code Do Not Modify
; package org.allbinary.game.rts.technology.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] TechEventHandler [BasicEventHandler]
  (setv #^ TechEventHandler eventHandler None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return TechEventHandler.eventHandler))
  (defn process [self eventObject eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv techEventListenerInterface eventListenerInterface)
    (techEventListenerInterface.onTechEvent eventObject)
    None))

; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
(defn _TechEventHandler_eventHandler []
  (return (TechEventHandler)))

(lazy_static TechEventHandler "eventHandler" _TechEventHandler_eventHandler)

