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
(defclass GeographicMapCellPositionTracking []
  (defn _init_fields [self]
    (setv self.currentGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.newGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.currentCellType GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getCurrentOverCellType [self geographicMap]
    (setv geographicMapCellPosition self.currentGeographicMapCellPosition)
    (when (!= geographicMapCellPosition self.previousGeographicMapCellPosition)
      (setv self.currentCellType (geographicMap.getCellTypeAt geographicMapCellPosition)))
    (return self.currentCellType))
  (defn updateStart [self gameCanvasInterface layer]
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface [AllBinaryGameCanvasInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (when (!= gameCanvasInterface SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (setv geographicMapCompositeInterface (gameCanvasInterface.getLayerManager))
      (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
      (setv self.newGeographicMapCellPosition (geographicMapInterface.getCellPositionAtXY (+ (layer.getXP) (layer.getHalfWidth)) (+ (layer.getYP) (layer.getHalfHeight))))
      (when (!= self.newGeographicMapCellPosition self.currentGeographicMapCellPosition)
        (setv self.currentGeographicMapCellPosition self.newGeographicMapCellPosition)
        (return True)))
    (return False))
  (defn updateEnd [self]
    (when (!= self.currentGeographicMapCellPosition self.previousGeographicMapCellPosition)
      (setv self.previousGeographicMapCellPosition self.currentGeographicMapCellPosition)
      (return True))
    (return False))
  (defn getPreviousGeographicMapCellPosition [self]
    (return self.previousGeographicMapCellPosition))
  (defn getCurrentGeographicMapCellPosition [self]
    (return self.currentGeographicMapCellPosition)))

; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvasInterface import AllBinaryGameCanvasInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
(import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
(import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])

