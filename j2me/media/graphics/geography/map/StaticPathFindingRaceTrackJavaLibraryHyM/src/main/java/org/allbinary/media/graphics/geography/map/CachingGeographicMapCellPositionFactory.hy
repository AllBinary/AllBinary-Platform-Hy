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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
(defclass [java_inherited_overloads] CachingGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory]
  (defn __init__ [self #^ BasicGeographicMap geographicMapInterface]
    (. (super) (__init__ geographicMapInterface))
    None)
  (defn createInstance [self #^ int i_column #^ int i_row #^ int width #^ int height]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactory [GeographicMapCellPositionFactory])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (GeographicMapCellPositionFactory.getHashtable))
    (setv cellPositionKey (CellPosition.toStringColRow i_column i_row))
    (setv cellPositionCanBeNull (hashtable.get cellPositionKey))
    (when (is cellPositionCanBeNull None)
      (setv cellPositionCanBeNull (self.geographicMapCellPositionFactoryInterface.getInstance self.geographicMapInterface i_column i_row (self.getColumns) (self.getRows) width height))
      (setv (get (get self.geographicMapCellPositionArray i_row) i_column) cellPositionCanBeNull)
      (hashtable.put cellPositionKey cellPositionCanBeNull))
    (return cellPositionCanBeNull)))

; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.util.ABHashtable import ABHashtable

