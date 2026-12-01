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
(import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
; Java interface
(defclass [java_inherited_overloads] TechEventListenerInterface [EventListenerInterface]
  (defn onTechEvent [self event]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (raise (NotImplementedError))))

; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject

