; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.mapping.event.InputMappingEventListenerInterface [InputMappingEventListenerInterface])
(defclass NullInputMappingEventListener [InputMappingEventListenerInterface]
  (setv #^ NullInputMappingEventListener NULL_INPUT_MAPPING_EVENT_LISTENER None)
  (defn onInputMappingEvent [self inputMappingEvent]
    None)
  (defn onEvent [self eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    None))

; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
(defn _NullInputMappingEventListener_NULL_INPUT_MAPPING_EVENT_LISTENER []
  (return (NullInputMappingEventListener)))

(lazy_static NullInputMappingEventListener "NULL_INPUT_MAPPING_EVENT_LISTENER" _NullInputMappingEventListener_NULL_INPUT_MAPPING_EVENT_LISTENER)

