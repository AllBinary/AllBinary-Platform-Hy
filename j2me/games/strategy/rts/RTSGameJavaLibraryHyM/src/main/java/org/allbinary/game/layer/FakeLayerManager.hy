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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
(import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
(defclass [java_inherited_overloads] FakeLayerManager [#* (java_bases AllBinaryGameLayerManager GeographicMapCompositeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "geographicMapInterfaceArray" None))
    (. (vars self) (setdefault "cachedGeographicMapCellTypes" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (setv self.geographicMapInterfaceArray BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY)
    (setv self.cachedGeographicMapCellTypes GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)
    None)
  (defn __init__ [self #^ GameInfo gameInfo]
    (__class__._java_defaults self)
    (import org.allbinary.game.GameInfo [GameInfo])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (. (super) (__init__ (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE) gameInfo))
    (__class__._init_fields self)
    None)
  (defn getGeographicMapInterface [self]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (return self.geographicMapInterfaceArray))
  (defn setGeographicMapInterface [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (setv self.geographicMapInterfaceArray geographicMapInterfaceArray)
    (setv self.cachedGeographicMapCellTypes (* [None] (len self.geographicMapInterfaceArray)))
    None)
  (defn geographicMapCellTypeArray [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (return self.cachedGeographicMapCellTypes)))

; from org.allbinary.game.GameInfo import GameInfo
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType

