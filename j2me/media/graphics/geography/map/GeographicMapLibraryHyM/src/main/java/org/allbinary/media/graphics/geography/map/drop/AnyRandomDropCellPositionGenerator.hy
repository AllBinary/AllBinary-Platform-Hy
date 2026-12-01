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
; package org.allbinary.media.graphics.geography.map.drop
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.media.graphics.geography.map.drop.BaseDropCellPositionGenerator [BaseDropCellPositionGenerator])
(defclass [java_inherited_overloads] AnyRandomDropCellPositionGenerator [BaseDropCellPositionGenerator]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "list_" None))
    (. (vars self) (setdefault "geographicMapInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.list_ (BasicArrayListD))
    (setv self.geographicMapInterface (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn update [self allBinaryGameLayerManager geographicMapInterface]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (setv self.geographicMapInterface geographicMapInterface)
    (setv basicGeographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv randomFactory (MyRandomFactory.getInstance))
    (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv total (* (tiledLayer.getColumns) (tiledLayer.getRows)))
    (setv randomColumn 0)
    (setv randomRow 0)
    (setv geographicMapCellPosition None)
    (setv index total)
    (while (>= (setx index (- index 1)) 0)
      (setv randomColumn (randomFactory.getAbsoluteNextInt (tiledLayer.getColumns)))
      (setv randomRow (randomFactory.getAbsoluteNextInt (tiledLayer.getRows)))
      (setv geographicMapCellPosition (basicGeographicMapCellPositionFactory.getAt randomColumn randomRow))
      (when (self.isDropAllowedAt geographicMapCellPosition)
        (self.list_.add geographicMapCellPosition)))
    None)
  (defn processTick [self allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap

