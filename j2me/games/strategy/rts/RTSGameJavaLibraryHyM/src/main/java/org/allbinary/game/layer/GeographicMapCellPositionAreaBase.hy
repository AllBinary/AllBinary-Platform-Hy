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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.GeographicMapCellPositionAreaInterface [GeographicMapCellPositionAreaInterface])
(defclass GeographicMapCellPositionAreaBase [GeographicMapCellPositionAreaInterface]
  (setv #^ GeographicMapCellPositionAreaBase NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE None)
  (defn getNextSurroundingGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getOccupyingGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn getSurroundingGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn update [self #^ BasicGeographicMap geographicMapInterface]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (raise (RuntimeError))))

; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE []
  (return (GeographicMapCellPositionAreaBase)))

(lazy_static GeographicMapCellPositionAreaBase "NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE" _GeographicMapCellPositionAreaBase_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE)

