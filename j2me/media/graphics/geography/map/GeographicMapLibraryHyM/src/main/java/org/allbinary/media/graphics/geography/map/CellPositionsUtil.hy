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
(defclass CellPositionsUtil []
  (setv #^ CellPositionsUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (setv self.reusableSingleThreadedSurroundingList (BasicArrayListS 8))
    (setv self.surroundArray [[(- 1) (- 1)] [0 (- 1)] [1 (- 1)] [(- 1) 1] [0 1] [1 1] [1 0] [(- 1) 0]])
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CellPositionsUtil.instance))
  (defn getAll [self #^ BasicGeographicMap geographicMapInterface #^ GeographicMapCellPosition topRightGeographicMapCellPosition #^ int columns #^ int rows #^ BasicArrayList reusableList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (reusableList.clear)
    (setv geographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv lastColumn (+ (topRightGeographicMapCellPosition.getColumn) columns))
    (setv lastRow (+ (topRightGeographicMapCellPosition.getRow) rows))
    (when (or (and (> columns 1) (> lastColumn (. (geographicMapInterface.getAllBinaryTiledLayer) (getColumns)))) (and (> rows 1) (> lastRow (. (geographicMapInterface.getAllBinaryTiledLayer) (getRows)))))
      (return reusableList))
    (for [rowIndex (range 0 rows)]
      (for [columnIndex (range 0 columns)]
        (setv geographicMapCellPosition (geographicMapCellPositionFactory.getAt (+ (topRightGeographicMapCellPosition.getColumn) columnIndex) (+ (topRightGeographicMapCellPosition.getRow) rowIndex)))
        (reusableList.add geographicMapCellPosition)))
    (return reusableList))
  (defn getAllSurrounding [self #^ BasicGeographicMap geographicMapInterface #^ BasicArrayList occupyList #^ BasicArrayList reusableList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (reusableList.clear)
    (for [index (range (if (and (<= (setx _jw (- (occupyList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv layerGeographicMapCellPosition (occupyList.get index))
      (setv surroundingGeographicMapCellPositionList (self.getAllSurroundingAt geographicMapInterface layerGeographicMapCellPosition self.reusableSingleThreadedSurroundingList))
      (for [index2 (range (if (and (<= (setx _jw (- (surroundingGeographicMapCellPositionList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (setv geographicMapCellPosition (surroundingGeographicMapCellPositionList.get index2))
        (when (and (not (reusableList.contains geographicMapCellPosition)) (not (occupyList.contains geographicMapCellPosition)))
          (reusableList.add geographicMapCellPosition))))
    (return reusableList))
  (defn getAllSurroundingAt [self #^ BasicGeographicMap geographicMapInterface #^ GeographicMapCellPosition layerGeographicMapCellPosition #^ BasicArrayList reusableSurroundingList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (reusableSurroundingList.clear)
    (setv geographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv row 0)
    (setv column 0)
    (for [index (range 0 8)]
      (setv column (+ (layerGeographicMapCellPosition.getColumn) (get (get self.surroundArray index) 0)))
      (setv row (+ (layerGeographicMapCellPosition.getRow) (get (get self.surroundArray index) 1)))
      (when (tiledLayer.isOnTileLayer column row)
        (setv geographicMapCellPosition (geographicMapCellPositionFactory.getAt column row))
        (reusableSurroundingList.add geographicMapCellPosition)))
    (return reusableSurroundingList)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
(defn _CellPositionsUtil_instance []
  (return (CellPositionsUtil)))

(lazy_static CellPositionsUtil "instance" _CellPositionsUtil_instance)

