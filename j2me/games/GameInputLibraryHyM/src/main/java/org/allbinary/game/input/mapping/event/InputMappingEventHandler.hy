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
; package org.allbinary.game.input.mapping.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.handler.BasicEventHandler [BasicEventHandler])
(defclass [java_inherited_overloads] InputMappingEventHandler [BasicEventHandler]
  (setv #^ InputMappingEventHandler gameKeyEventHandler None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return InputMappingEventHandler.gameKeyEventHandler))
  (defn process [self eventObject eventListenerInterface]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (setv inputMappingEventListenerInterface eventListenerInterface)
    (inputMappingEventListenerInterface.onInputMappingEvent eventObject)
    None))

; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface
(defn _InputMappingEventHandler_gameKeyEventHandler []
  (return (InputMappingEventHandler)))

(lazy_static InputMappingEventHandler "gameKeyEventHandler" _InputMappingEventHandler_gameKeyEventHandler)

