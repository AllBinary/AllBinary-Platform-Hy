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
(defclass SimpleGeographicMap []
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "id" (vars self))
      (setv self.id None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "cellTypeIdToGeographicMapCellType" (vars self))
      (setv self.cellTypeIdToGeographicMapCellType None))
    (when (not-in "tiledLayer" (vars self))
      (setv self.tiledLayer None))
    (setv self.foregroundBasicColor (. (BasicColorFactory.getInstance) NULL_COLOR))
    (setv self.backgroundBasicColor (. (BasicColorFactory.getInstance) NULL_COLOR))
    (setv self.geographicMapCellTypeFactory (GeographicMapCellTypeFactory.getInstance))
    None)
  (defn __init__ [self #^ int id #^ str name #^ (get list int) cellTypeIdToGeographicMapCellType #^ AllBinaryTiledLayer tiledLayer #^ BasicColor foregroundBasicColor #^ BasicColor backgroundBasicColor]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (__class__._init_fields self)
    (setv self.id id)
    (setv self.name name)
    (setv self.cellTypeIdToGeographicMapCellType cellTypeIdToGeographicMapCellType)
    (setv self.tiledLayer tiledLayer)
    (self.setBackgroundBasicColor backgroundBasicColor)
    (self.setForegroundBasicColor foregroundBasicColor)
    None)
  (defn getId [self]
    (return self.id))
  (defn getName [self]
    (return self.name))
  (defn reset [self]
    None)
  (defn getAllBinaryTiledLayer [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (return self.tiledLayer))
  (defn getCellTypeAt [self #^ GeographicMapCellPosition cellPosition]
    (setv i_column (cellPosition.getColumn))
    (setv i_row (cellPosition.getRow))
    (setv cellTypeId (self.tiledLayer.getCell i_column i_row))
    (when (< cellTypeId 0)
      (setv cellTypeId (self.tiledLayer.getAnimatedTile cellTypeId)))
    (return (self.geographicMapCellTypeFactory.get (get self.cellTypeIdToGeographicMapCellType cellTypeId))))
  (defn getCellTypeFromMapCellTypeInt [self #^ int cellTypeId]
    (return (get self.cellTypeIdToGeographicMapCellType cellTypeId)))
  (defn getForegroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.foregroundBasicColor))
  (defn setForegroundBasicColor [self #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.foregroundBasicColor foregroundBasicColor)
    None)
  (defn getBackgroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.backgroundBasicColor))
  (defn setBackgroundBasicColor [self #^ BasicColor backgroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.backgroundBasicColor backgroundBasicColor)
    None))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])

