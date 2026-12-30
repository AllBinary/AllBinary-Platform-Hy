; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.behavior.topview
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.behavior.topview.TopViewCharacterBehavior [TopViewCharacterBehavior])
(defclass [java_inherited_overloads] NonPlayerTopViewCharacterBehavior [TopViewCharacterBehavior]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "geographicMapBehavior" None))
    (. (vars self) (setdefault "CLIFF" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior [MultiGeographicMapBehavior])
    (import org.allbinary.game.terrain.BasicTerrainInfo [BasicTerrainInfo])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (setv self.geographicMapBehavior (MultiGeographicMapBehavior))
    (setv self.CLIFF (BasicTerrainInfo (. (AngleFactory.getInstance) DOWN)))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn terrainEvent [self #^ AllBinaryLayer layer #^ Direction direction #^ int x #^ int y #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ (get list GeographicMapCellType) geographicMapCellTypeArray #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.game.terrain.TerrainEvent [TerrainEvent])
    (import org.allbinary.game.terrain.TerrainEventCircularStaticPool [TerrainEventCircularStaticPool])
    (import org.allbinary.game.terrain.TerrainEventHandler [TerrainEventHandler])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv maxColumns (. (get geographicMapInterfaceArray 0) (getAllBinaryTiledLayer) (getColumns)))
    (when (and (> (geographicMapCellPosition.getColumn) 0) (< (geographicMapCellPosition.getColumn) maxColumns))
      (setv nextTerrainGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (setv geographicMapCellPositionFactory (. (get geographicMapInterfaceArray 0) (getGeographicMapCellPositionFactory)))
      (cond
        (is direction (. (DirectionFactory.getInstance) LEFT))
          (setv nextTerrainGeographicMapCellPosition (geographicMapCellPositionFactory.getAt (- (geographicMapCellPosition.getColumn) 1) (geographicMapCellPosition.getRow)))
        (is direction (. (DirectionFactory.getInstance) RIGHT))
          (setv nextTerrainGeographicMapCellPosition (geographicMapCellPositionFactory.getAt (+ (geographicMapCellPosition.getColumn) 1) (geographicMapCellPosition.getRow))))
      (self.geographicMapBehavior.getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray nextTerrainGeographicMapCellPosition)
      (setv hasSolidBlock (self.hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (when (not hasSolidBlock)
        (setv terrainEvent (. (TerrainEventCircularStaticPool.getInstance) (getNext self.CLIFF)))
        (. (TerrainEventHandler.getInstance layer) (fireEvent terrainEvent))))
    None)
  (defn terrainMove [self #^ AllBinaryLayer layer #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ int x #^ int y]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (layer.moveDXY x y)
    None))

; from org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior import MultiGeographicMapBehavior
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.game.terrain.BasicTerrainInfo import BasicTerrainInfo
; from org.allbinary.game.terrain.TerrainEvent import TerrainEvent
; from org.allbinary.game.terrain.TerrainEventCircularStaticPool import TerrainEventCircularStaticPool
; from org.allbinary.game.terrain.TerrainEventHandler import TerrainEventHandler
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory

