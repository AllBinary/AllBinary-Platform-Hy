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
; package org.allbinary.game.tracking
(import __future__ [annotations])
(import org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface [AllBinaryEventObjectFactoryInterface])
(defclass TrackingEventFactory [AllBinaryEventObjectFactoryInterface]
  (defn __init__ [self]
    None)
  (defn getInstance [self]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (return (TrackingEvent (TrackingEventHandler.getInstance)))))

; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject

