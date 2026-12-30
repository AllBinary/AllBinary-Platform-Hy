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
; package org.allbinary.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass RaceTrackData []
  (defn _init_fields [self]
    (import javax.microedition.lcdui.NullImage [NullImage])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.tileSetImage NullImage.NULL_IMAGE)
    (setv self.miniTileSetImage NullImage.NULL_IMAGE)
    (setv self.cellWidth 0)
    (setv self.cellHeight 0)
    (setv self.miniCellWidth 0)
    (setv self.miniCellHeight 0)
    (setv self.mapArray (. (NullUtil.getInstance) NULL_INT_ARRAY_ARRAY))
    (setv self.cellTypeIdToGeographicMapCellTypeArray (. (NullUtil.getInstance) NULL_INT_ARRAY))
    (setv self.NO_OVER_PASSES_ARRAY (* [None] 0))
    (setv self.overPassGeographicMapCellPositionArray self.NO_OVER_PASSES_ARRAY)
    (when (not-in "id" (vars self))
      (setv self.id None))
    None)
  (defn __init__ [self #^ int id #^ int cellWidth #^ int cellHeight #^ int miniCellWidth #^ int miniCellHeight #^ (get list int) cellTypeIdToGeographicMapCellTypeArray #^ (get list (get list int)) mapArray]
    (__class__._init_fields self)
    (setv self.id id)
    (setv self.cellWidth cellWidth)
    (setv self.cellHeight cellHeight)
    (setv self.miniCellWidth miniCellWidth)
    (setv self.miniCellHeight miniCellHeight)
    (setv self.mapArray mapArray)
    (setv self.cellTypeIdToGeographicMapCellTypeArray cellTypeIdToGeographicMapCellTypeArray)
    None)
  (defn setMapArray [self #^ (get list (get list int)) mapArray]
    (setv self.mapArray mapArray)
    None)
  (defn getMapArray [self]
    (return self.mapArray))
  (defn setCellTypeIdToGeographicMapCellTypeArray [self #^ (get list int) cellTypeIdToGeographicMapCellTypeArray]
    (setv self.cellTypeIdToGeographicMapCellTypeArray cellTypeIdToGeographicMapCellTypeArray)
    None)
  (defn getCellTypeIdToGeographicMapCellTypeArray [self]
    (return self.cellTypeIdToGeographicMapCellTypeArray))
  (defn setCellWidth [self #^ int cellWidth]
    (setv self.cellWidth cellWidth)
    None)
  (defn getCellWidth [self]
    (return self.cellWidth))
  (defn setCellHeight [self #^ int cellHeight]
    (setv self.cellHeight cellHeight)
    None)
  (defn getCellHeight [self]
    (return self.cellHeight))
  (defn getOverPassGeographicMapCellPositionArray [self]
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (return self.overPassGeographicMapCellPositionArray))
  (defn setOverPassGeographicMapCellPositionArray [self #^ (get list CellPosition) overPassGeographicMapCellPositionArray]
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (setv self.overPassGeographicMapCellPositionArray overPassGeographicMapCellPositionArray)
    None)
  (defn getTileSetImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (return self.tileSetImage))
  (defn setTileSetImage [self #^ Image tileSetImage]
    (import javax.microedition.lcdui.Image [Image])
    (setv self.tileSetImage tileSetImage)
    None)
  (defn getMiniTileSetImage [self]
    (import javax.microedition.lcdui.Image [Image])
    (return self.miniTileSetImage))
  (defn setMiniTileSetImage [self #^ Image miniTileSetImage]
    (import javax.microedition.lcdui.Image [Image])
    (setv self.miniTileSetImage miniTileSetImage)
    None)
  (defn getMiniCellWidth [self]
    (return self.miniCellWidth))
  (defn setMiniCellWidth [self #^ int miniCellWidth]
    (setv self.miniCellWidth miniCellWidth)
    None)
  (defn getMiniCellHeight [self]
    (return self.miniCellHeight))
  (defn setMiniCellHeight [self #^ int miniCellHeight]
    (setv self.miniCellHeight miniCellHeight)
    None)
  (defn setId [self #^ int id]
    (setv self.id id)
    None)
  (defn getId [self]
    (return self.id)))

; from javax.microedition.lcdui.Image import Image
; from javax.microedition.lcdui.NullImage import NullImage
; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.logic.NullUtil import NullUtil

