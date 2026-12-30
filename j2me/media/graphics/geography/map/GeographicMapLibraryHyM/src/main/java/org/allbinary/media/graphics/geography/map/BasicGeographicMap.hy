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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.media.graphics.geography.map.SimpleGeographicMap [SimpleGeographicMap])
(import org.allbinary.media.graphics.geography.map.GeographicMapInterface [GeographicMapInterface])
(defclass [java_inherited_overloads] BasicGeographicMap [#* (java_bases SimpleGeographicMap GeographicMapInterface)]
  (setv #^ (get list BasicGeographicMap) NULL_BASIC_GEOGRAPHIC_MAP_ARRAY (* [None] 0))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "mathUtil" None))
    (. (vars self) (setdefault "geographicMapCellPositionFactory" None))
    (. (vars self) (setdefault "geographicMapCellPositionFactoryInterface" None))
    (. (vars self) (setdefault "geographicMapCellTypeFactory_pBasicGeographicMap" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv self.mathUtil (MathUtil.getInstance))
    (when (not-in "geographicMapCellPositionFactory" (vars self))
      (setv self.geographicMapCellPositionFactory None))
    (when (not-in "geographicMapCellPositionFactoryInterface" (vars self))
      (setv self.geographicMapCellPositionFactoryInterface None))
    (when (not-in "geographicMapCellTypeFactory_pBasicGeographicMap" (vars self))
      (setv self.geographicMapCellTypeFactory_pBasicGeographicMap None))
    None)
  (defn __init__ [self #^ int id #^ str name #^ (get list int) cellTypeIdToGeographicMapCellType #^ AllBinaryTiledLayer tiledLayer #^ BasicColor foregroundBasicColor #^ BasicColor backgroundBasicColor #^ GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface #^ GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory #^ GeographicMapCellTypeFactory geographicMapCellTypeFactory]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ id name cellTypeIdToGeographicMapCellType tiledLayer foregroundBasicColor backgroundBasicColor))
    (__class__._init_fields self)
    (setv self.geographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface)
    (setv self.geographicMapCellPositionFactory (geographicMapCellPositionBaseFactory.getInstance self))
    (setv self.geographicMapCellTypeFactory_pBasicGeographicMap geographicMapCellTypeFactory)
    None)
  (defn getCellPosition [self #^ int direction #^ GeographicMapCellPosition oldGeographicMapCellPosition]
    (setv switch_value direction)
    (cond
      (in switch_value #(0))
        (return (self.geographicMapCellPositionFactory.getAt (- (oldGeographicMapCellPosition.getColumn) 1) (oldGeographicMapCellPosition.getRow)))
      (in switch_value #(1))
        (return (self.geographicMapCellPositionFactory.getAt (+ (oldGeographicMapCellPosition.getColumn) 1) (oldGeographicMapCellPosition.getRow)))
      (in switch_value #(2))
        (return (self.geographicMapCellPositionFactory.getAt (oldGeographicMapCellPosition.getColumn) (- (oldGeographicMapCellPosition.getRow) 1)))
      (in switch_value #(3))
        (return (self.geographicMapCellPositionFactory.getAt (oldGeographicMapCellPosition.getColumn) (+ (oldGeographicMapCellPosition.getRow) 1)))
      True
        (raise (Exception "Only Four Directions")))
    None)
  (defn getCellPositionNoThrow [self #^ int direction #^ GeographicMapCellPosition oldGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv switch_value direction)
    (cond
      (in switch_value #(0))
        (do
          (if (>= (- (oldGeographicMapCellPosition.getColumn) 1) 0)
            (return (self.geographicMapCellPositionFactory.getAt (- (oldGeographicMapCellPosition.getColumn) 1) (oldGeographicMapCellPosition.getRow)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (if (< (+ (oldGeographicMapCellPosition.getColumn) 1) (. (self.getAllBinaryTiledLayer) (getColumns)))
            (return (self.geographicMapCellPositionFactory.getAt (+ (oldGeographicMapCellPosition.getColumn) 1) (oldGeographicMapCellPosition.getRow)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (if (>= (- (oldGeographicMapCellPosition.getRow) 1) 0)
            (return (self.geographicMapCellPositionFactory.getAt (oldGeographicMapCellPosition.getColumn) (- (oldGeographicMapCellPosition.getRow) 1)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (if (< (+ (oldGeographicMapCellPosition.getRow) 1) (. (self.getAllBinaryTiledLayer) (getRows)))
            (return (self.geographicMapCellPositionFactory.getAt (oldGeographicMapCellPosition.getColumn) (+ (oldGeographicMapCellPosition.getRow) 1)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
      (in switch_value #(1))
        (do
          (if (< (+ (oldGeographicMapCellPosition.getColumn) 1) (. (self.getAllBinaryTiledLayer) (getColumns)))
            (return (self.geographicMapCellPositionFactory.getAt (+ (oldGeographicMapCellPosition.getColumn) 1) (oldGeographicMapCellPosition.getRow)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (if (>= (- (oldGeographicMapCellPosition.getRow) 1) 0)
            (return (self.geographicMapCellPositionFactory.getAt (oldGeographicMapCellPosition.getColumn) (- (oldGeographicMapCellPosition.getRow) 1)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (if (< (+ (oldGeographicMapCellPosition.getRow) 1) (. (self.getAllBinaryTiledLayer) (getRows)))
            (return (self.geographicMapCellPositionFactory.getAt (oldGeographicMapCellPosition.getColumn) (+ (oldGeographicMapCellPosition.getRow) 1)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
      (in switch_value #(2))
        (do
          (if (>= (- (oldGeographicMapCellPosition.getRow) 1) 0)
            (return (self.geographicMapCellPositionFactory.getAt (oldGeographicMapCellPosition.getColumn) (- (oldGeographicMapCellPosition.getRow) 1)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (if (< (+ (oldGeographicMapCellPosition.getRow) 1) (. (self.getAllBinaryTiledLayer) (getRows)))
            (return (self.geographicMapCellPositionFactory.getAt (oldGeographicMapCellPosition.getColumn) (+ (oldGeographicMapCellPosition.getRow) 1)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
      (in switch_value #(3))
        (do
          (if (< (+ (oldGeographicMapCellPosition.getRow) 1) (. (self.getAllBinaryTiledLayer) (getRows)))
            (return (self.geographicMapCellPositionFactory.getAt (oldGeographicMapCellPosition.getColumn) (+ (oldGeographicMapCellPosition.getRow) 1)))
            (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
          (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
      True
        (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    None)
  (defn isOfFourDirections [self #^ GeographicMapCellPosition oldGeographicMapCellPosition #^ GeographicMapCellPosition newGeographicMapCellPosition]
    (for [index (range 0 4)]
      (when (is newGeographicMapCellPosition (self.getCellPositionNoThrow index oldGeographicMapCellPosition))
        (return True)))
    (return False))
  (defn getCellPositionAtXY [self #^ int x #^ int y]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (setv allBinaryTiledLayer (self.getAllBinaryTiledLayer))
    (setv i_column (self.mathUtil.abs (java_divide x (allBinaryTiledLayer.getCellHeight))))
    (setv i_row (self.mathUtil.abs (java_divide y (allBinaryTiledLayer.getCellWidth))))
    (return (self.geographicMapCellPositionFactory.getAt i_column i_row)))
  (defn getCellPositionAtXYNoThrow [self #^ int x #^ int y]
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (setv allBinaryTiledLayer (self.getAllBinaryTiledLayer))
    (setv i_column (self.mathUtil.abs (java_divide x (allBinaryTiledLayer.getCellHeight))))
    (setv i_row (self.mathUtil.abs (java_divide y (allBinaryTiledLayer.getCellWidth))))
    (if (and (> (allBinaryTiledLayer.getColumns) i_column) (> (allBinaryTiledLayer.getRows) i_row))
      (try
        (return (self.geographicMapCellPositionFactory.getAt i_column i_row))
        (except [e Exception]
          (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
      (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    None)
  (defn isOnMap [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (setv allBinaryTiledLayer (self.getAllBinaryTiledLayer))
    (setv i_column (geographicMapCellPosition.getColumn))
    (setv i_row (geographicMapCellPosition.getRow))
    (if (and (> (allBinaryTiledLayer.getColumns) i_column) (> (allBinaryTiledLayer.getRows) i_row))
      (return True)
      (return False))
    None)
  (defn getCellPositionAtNoThrow [self #^ int x #^ int y #^ int x2 #^ int y2 #^ BasicArrayList geographicMapCellPositionList]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (geographicMapCellPositionList.clear)
    (setv allBinaryTiledLayer (self.getAllBinaryTiledLayer))
    (setv i_columnMin (self.mathUtil.abs (java_divide x (allBinaryTiledLayer.getCellHeight))))
    (setv i_rowMin (self.mathUtil.abs (java_divide y (allBinaryTiledLayer.getCellWidth))))
    (setv i_columnMax (+ (self.mathUtil.abs (java_divide x2 (allBinaryTiledLayer.getCellHeight))) 1))
    (setv i_rowMax (+ (self.mathUtil.abs (java_divide y2 (allBinaryTiledLayer.getCellWidth))) 1))
    (for [columnIndex (range i_columnMin i_columnMax)]
      (for [rowIndex (range i_rowMin i_rowMax)]
        (when (and (> (allBinaryTiledLayer.getColumns) columnIndex) (> (allBinaryTiledLayer.getRows) rowIndex))
          (geographicMapCellPositionList.add (self.geographicMapCellPositionFactory.getAt columnIndex rowIndex)))))
    (return geographicMapCellPositionList))
  (defn getCellPositionsAt [self #^ Layer layer #^ (get list (get list GeographicMapCellPosition)) currentCellPositionArray #^ (get list (get list GeographicMapCellPosition)) cellPositionArray]
    (import org.allbinary.layer.Layer [Layer])
    (setv hasChanged False)
    (setv size (len cellPositionArray))
    (setv size2 (len (get cellPositionArray 0)))
    (setv xPortion (java_divide (layer.getXP) (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv yPortion (java_divide (layer.getYP) (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (for [index (range 0 size)]
      (for [index2 (range 0 size2)]
        (setv x (if (and (<= (setx _jw (* xPortion index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (setv y (if (and (<= (setx _jw (* yPortion index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
        (. (get cellPositionArray index) (__setitem__ index2 (self.getCellPositionAtXY x y)))
        (when (is-not (get (get currentCellPositionArray index) index2) (get (get cellPositionArray index) index2))
          (setv hasChanged True))))
    (return hasChanged))
  (defn getCellTypeAtXY [self #^ int x #^ int y]
    (setv cellPosition (self.getCellPositionAtXY x y))
    (return (self.getCellTypeAt cellPosition)))
  (defn getGeographicMapCellPositionFactory [self]
    (return self.geographicMapCellPositionFactory))
  (defn getGeographicMapCellPositionFactoryInterface [self]
    (return self.geographicMapCellPositionFactoryInterface))
  (defn getGeographicMapCellTypeFactory [self]
    (return self.geographicMapCellTypeFactory_pBasicGeographicMap))
  (defn getId [self]
    (return (java_super_call (super) "getId")))
  (defn getName [self]
    (return (java_super_call (super) "getName")))
  (defn reset [self]
    (java_super_call (super) "reset")
    None)
  (defn getAllBinaryTiledLayer [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (return (java_super_call (super) "getAllBinaryTiledLayer")))
  (defn getCellTypeFromMapCellTypeInt [self #^ int cellTypeId]
    (return (java_super_call (super) "getCellTypeFromMapCellTypeInt" cellTypeId)))
  (defn getCellTypeAt [self #^ GeographicMapCellPosition cellPosition]
    (return (java_super_call (super) "getCellTypeAt" cellPosition)))
  (defn getForegroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (java_super_call (super) "getForegroundBasicColor")))
  (defn getBackgroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return (java_super_call (super) "getBackgroundBasicColor"))))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.layer.Layer import Layer
; from org.allbinary.logic.math.MathUtil import MathUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList

