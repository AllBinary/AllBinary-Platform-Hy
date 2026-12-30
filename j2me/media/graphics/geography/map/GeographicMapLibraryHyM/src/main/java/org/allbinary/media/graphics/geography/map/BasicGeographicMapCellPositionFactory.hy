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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass BasicGeographicMapCellPositionFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "geographicMapCellPositionArray" (vars self))
      (setv self.geographicMapCellPositionArray None))
    (when (not-in "geographicMapInterface" (vars self))
      (setv self.geographicMapInterface None))
    (when (not-in "geographicMapCellPositionFactoryInterface" (vars self))
      (setv self.geographicMapCellPositionFactoryInterface None))
    (when (not-in "columns" (vars self))
      (setv self.columns 0))
    (when (not-in "rows" (vars self))
      (setv self.rows 0))
    (when (not-in "tiledLayer" (vars self))
      (setv self.tiledLayer None))
    None)
  (defn __init__ [self #^ BasicGeographicMap geographicMapInterface]
    (__class__._init_fields self)
    (setv self.geographicMapInterface geographicMapInterface)
    (setv self.geographicMapCellPositionFactoryInterface (self.geographicMapInterface.getGeographicMapCellPositionFactoryInterface))
    (setv self.tiledLayer (self.geographicMapInterface.getAllBinaryTiledLayer))
    (setv self.columns (self.tiledLayer.getColumns))
    (setv self.rows (self.tiledLayer.getRows))
    (setv self.geographicMapCellPositionArray (lfor _ (range self.rows) (* [None] self.columns)))
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (setv tiledLayer self.tiledLayer)
    (setv columns (self.getColumns))
    (setv rows (self.getRows))
    (setv width (tiledLayer.getCellWidth))
    (setv height (tiledLayer.getCellHeight))
    (for [column (range 0 columns)]
      (for [row (range 0 rows)]
        (self.createInstance column row width height)))
    None)
  (defn visit [self #^ GeographicMapCellPositionFactoryInitVisitorInterface geographicMapCelPositionFactoryInitVisitorInterface]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv tiledLayer self.tiledLayer)
    (setv columns (self.getColumns))
    (setv rows (self.getRows))
    (try
      (setv cellPosition None)
      (for [column (range 0 columns)]
        (for [row (range 0 rows)]
          (setv cellPosition (self.getAt column row))
          (geographicMapCelPositionFactoryInitVisitorInterface.visit tiledLayer cellPosition)))
      (except [e Exception]
        (setv commonSeps (CommonSeps.getInstance))
        (self.logUtil.put (str (. (StringMaker) (append commonSeps.BRACKET_OPEN) (appendint rows) (append commonSeps.BRACKET_CLOSE) (append commonSeps.BRACKET_OPEN) (appendint columns) (append commonSeps.BRACKET_CLOSE))) self "visit" e)
        (raise e)))
    None)
  (defn getAt [self #^ int i_column #^ int i_row]
    (return (get (get self.geographicMapCellPositionArray i_row) i_column)))
  (defn getInstance [self #^ GeographicMapCellPosition anotherMapGeographicMapCellPosition]
    (return (self.getAt (anotherMapGeographicMapCellPosition.getColumn) (anotherMapGeographicMapCellPosition.getRow))))
  (defn createInstance [self #^ int i_column #^ int i_row #^ int width #^ int height]
    (setv cellPositionCanBeNull (get (get self.geographicMapCellPositionArray i_row) i_column))
    (when (is cellPositionCanBeNull None)
      (setv cellPositionCanBeNull (self.geographicMapCellPositionFactoryInterface.getInstance self.geographicMapInterface i_column i_row self.columns self.rows width height))
      (setv (get (get self.geographicMapCellPositionArray i_row) i_column) cellPositionCanBeNull))
    (return cellPositionCanBeNull))
  (defn getColumns [self]
    (return self.columns))
  (defn getRows [self]
    (return self.rows)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

