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
; package org.allbinary.logic.util.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
(defclass NullEventListener [EventListenerInterface]
  (setv #^ NullEventListener NULL_EVENT_LISTENER None)
  (defn onEvent [self eventObject]
    None))

(defn _NullEventListener_NULL_EVENT_LISTENER []
  (return (NullEventListener)))

(lazy_static NullEventListener "NULL_EVENT_LISTENER" _NullEventListener_NULL_EVENT_LISTENER)

