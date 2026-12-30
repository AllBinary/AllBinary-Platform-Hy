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
; package org.allbinary.bounds
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.bounds.event.BoundsChangeEventListener [BoundsChangeEventListener])
(defclass LayerBounds [BoundsChangeEventListener]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "rectangle" (vars self))
      (setv self.rectangle None))
    None)
  (defn __init__ [self #^ Rectangle rectangle]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (__class__._init_fields self)
    (setv self.rectangle rectangle)
    None)
  (defn getRectangleP [self]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (return self.rectangle))
  (defn visit [self #^ BoundsVisitorInterface boundsVisitorInterface]
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onBoundsChangeEvent [self #^ BoundsChangeEvent boundsChangeEvent]
    (import org.allbinary.bounds.event.BoundsChangeEvent [BoundsChangeEvent])
    (setv self.rectangle (boundsChangeEvent.getRectangle))
    None))

; from org.allbinary.bounds.event.BoundsChangeEvent import BoundsChangeEvent
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings

