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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface [GeographicMapCellPositionFactoryInterface])
(defclass SimpleGeographicMapCellPositionFactory [GeographicMapCellPositionFactoryInterface]
  (setv #^ GeographicMapCellPosition NULL_GEOGRAPHIC_MAP_CELL_POSITION None)
  (defn getInstance [self #^ BasicGeographicMap geographicMapInterface #^ int i_column #^ int i_row #^ int columns #^ int rows #^ int width #^ int height]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return (GeographicMapCellPosition i_column i_row columns rows width height))))

(defn _SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION []
  (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
  (return (GeographicMapCellPosition (- 1) (- 1) (- 1) (- 1) (- 1) (- 1))))

(lazy_static SimpleGeographicMapCellPositionFactory "NULL_GEOGRAPHIC_MAP_CELL_POSITION" _SimpleGeographicMapCellPositionFactory_NULL_GEOGRAPHIC_MAP_CELL_POSITION)

