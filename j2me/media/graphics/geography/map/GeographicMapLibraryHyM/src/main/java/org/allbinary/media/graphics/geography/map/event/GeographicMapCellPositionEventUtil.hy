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
; package org.allbinary.media.graphics.geography.map.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass GeographicMapCellPositionEventUtil []
  (defn _init_fields [self]
    (when (not-in "geographicMapCellPositionEvent" (vars self))
      (setv self.geographicMapCellPositionEvent None))
    (setv self.geographicMapCellPositionEventHandler (GeographicMapCellPositionEventHandler.getInstance))
    None)
  (defn __init__ [self #^ object anyType]
    (import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEvent [GeographicMapCellPositionEvent])
    (import org.allbinary.graphics.CellPositionFactory [CellPositionFactory])
    (__class__._init_fields self)
    (setv self.geographicMapCellPositionEvent (GeographicMapCellPositionEvent anyType (. (CellPositionFactory.getInstance) NONE)))
    None)
  (defn update [self #^ GeographicMapCellPositionTracking geographicMapCellPositionTracking]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking [GeographicMapCellPositionTracking])
    (self.geographicMapCellPositionEvent.setGeographicMapCellPosition (geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition))
    (self.geographicMapCellPositionEventHandler.fireEvent self.geographicMapCellPositionEvent)
    None)
  (defn remove [self #^ GeographicMapCellPositionTracking geographicMapCellPositionTracking]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking [GeographicMapCellPositionTracking])
    (self.geographicMapCellPositionEvent.setGeographicMapCellPosition (geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition))
    (self.geographicMapCellPositionEventHandler.fireRemoveEvent self.geographicMapCellPositionEvent)
    None))

; from org.allbinary.graphics.CellPositionFactory import CellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPositionTracking import GeographicMapCellPositionTracking
(import org.allbinary.media.graphics.geography.map.event.GeographicMapCellPositionEventHandler [GeographicMapCellPositionEventHandler])

