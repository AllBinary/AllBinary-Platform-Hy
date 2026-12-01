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
; package org.allbinary.logic.util.event.handler
; Java interface
(import __future__ [annotations])
(defclass BasicEventHandlerInterface []
  (defn addListenerInterface [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (raise (NotImplementedError)))
  (defn fireEvent [self eventObject]
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (raise (NotImplementedError)))
  (defn removeAllListeners [self]
    (raise (NotImplementedError)))
  (defn removeListener [self eventListenerInterface]
    (import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
    (raise (NotImplementedError))))

; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventListenerInterface import EventListenerInterface

