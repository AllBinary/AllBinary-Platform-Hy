; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer.waypoint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.building.event.BuildingEventListenerInterface [BuildingEventListenerInterface])
(import org.allbinary.game.layer.waypoint.WaypointBase [WaypointBase])
(defclass [java_inherited_overloads] Waypoint [#* (java_bases WaypointBase BuildingEventListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicArrayListUtil" None))
    (. (vars self) (setdefault "ownerLayer" None))
    (. (vars self) (setdefault "endList" None))
    (. (vars self) (setdefault "paths" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    (when (not-in "ownerLayer" (vars self))
      (setv self.ownerLayer None))
    (setv self.endList (self.basicArrayListUtil.getImmutableInstance))
    (setv self.paths self.basicArrayListUtil.NULL_ARRAY_OF_ARRAY)
    None)
  (defn __init__ [self #^ PathFindingLayerInterface ownerLayer #^ Sound sound]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.media.audio.Sound [Sound])
    (. (super) (__init__ sound))
    (__class__._init_fields self)
    (setv self.ownerLayer ownerLayer)
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    (setv geographicMapCompositeInterface allBinaryGameLayerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (when (is-not self.paths self.basicArrayListUtil.NULL_ARRAY_OF_ARRAY)
      (raise (RuntimeError)))
    (setv self.endList (self.ownerLayer.getEndGeographicMapCellPositionList))
    (setv self.paths ((fn [_jd1 _jd2] (lfor _ (range _jd1) (* [None] _jd2))) (tiledLayer.getColumns) (tiledLayer.getRows)))
    (self.clearPaths)
    None)
  (defn releaseCachedPaths [self]
    (import org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory [BasicGeographicMapExtractedPathsCacheFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv columnIndex (len self.paths))
    (while (>= (setx columnIndex (if (> columnIndex (- 1073741823)) (- columnIndex 1) (if (!= columnIndex (- 2147483648)) (- columnIndex 1) 2147483647))) 0)
      (setv rowIndex (len self.paths))
      (while (>= (setx rowIndex (if (> rowIndex (- 1073741823)) (- rowIndex 1) (if (!= rowIndex (- 2147483648)) (- rowIndex 1) 2147483647))) 0)
        (setv pathsList (get (get self.paths columnIndex) rowIndex))
        (when (is-not pathsList (self.basicArrayListUtil.getImmutableInstance))
          (. (BasicGeographicMapExtractedPathsCacheFactory.getInstance) (release pathsList)))))
    None)
  (defn getPathsListFromCacheOnly [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (get (get self.paths (geographicMapCellPosition.getColumn)) (geographicMapCellPosition.getRow))))
  (defn getPathsListRunnable [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv pathsList (get (get self.paths (geographicMapCellPosition.getColumn)) (geographicMapCellPosition.getRow)))
    (when (is pathsList (self.basicArrayListUtil.getImmutableInstance))
      (setv pathsList (self.createPaths geographicMapCellPosition))
      (setv (get (get self.paths (geographicMapCellPosition.getColumn)) (geographicMapCellPosition.getRow)) pathsList))
    (return pathsList))
  (defn getEndGeographicMapCellPosition [self #^ GeographicMapCellPosition startGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv endGeographicMapCellPosition (self.basicArrayListUtil.getRandom self.endList))
    (when (is startGeographicMapCellPosition endGeographicMapCellPosition)
      (for [index (range (if (and (<= (setx _jw (- (self.endList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (setv endGeographicMapCellPosition (self.endList.get index))
        (when (is-not startGeographicMapCellPosition endGeographicMapCellPosition)
          (break))))
    (return endGeographicMapCellPosition))
  (defn createPaths [self #^ GeographicMapCellPosition startGeographicMapCellPosition]
    (import org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory [PathFindingInfoFactory])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator [CustomMapGenerator])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap [RaceTrackGeographicMap])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.media.graphics.geography.pathfinding.PathGenerator [PathGenerator])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (when (= (self.endList.size) 0)
      (return (self.basicArrayListUtil.getImmutableInstance)))
    (setv endGeographicMapCellPosition (self.getEndGeographicMapCellPosition startGeographicMapCellPosition))
    (when (is endGeographicMapCellPosition None)
      (return (self.basicArrayListUtil.getImmutableInstance)))
    (when (is startGeographicMapCellPosition endGeographicMapCellPosition)
      (if (self.ownerLayer.shouldHandleStartSameAsEnd)
        (return (self.basicArrayListUtil.getImmutableInstance))
        (raise (Exception (+ "Start should not be End: " (str (self.endList.size)))))))
    (setv geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv raceTrackGeographicMap geographicMapInterface)
    (setv raceTrackGeographicMapCellTypeFactory (raceTrackGeographicMap.getGeographicMapCellTypeFactory))
    (setv customMapGenerator (raceTrackGeographicMap.getCustomMapGenerator))
    (customMapGenerator.copyMapIntoCustomMap)
    (setv customMapArray (customMapGenerator.getCustomMapArray))
    (. (get customMapArray (startGeographicMapCellPosition.getRow)) (__setitem__ (startGeographicMapCellPosition.getColumn) (raceTrackGeographicMapCellTypeFactory.getStartType)))
    (. (get customMapArray (endGeographicMapCellPosition.getRow)) (__setitem__ (endGeographicMapCellPosition.getColumn) (raceTrackGeographicMapCellTypeFactory.getEndType)))
    (setv pathFindingInfo (. (PathFindingInfoFactory.getInstance) (getInstancePathFindingInfo raceTrackGeographicMap customMapArray)))
    (setv list_ (. (PathGenerator.getInstance) (getInstanceNoCache geographicMapInterface pathFindingInfo 2)))
    (when (< (list_.size) 1)
      (raise (Exception "Path may have been cleared by clearing caching")))
    (return list_))
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onBuildingEvent [self #^ RTSLayerEvent event]
    (import org.allbinary.game.layer.RTSLayerEvent [RTSLayerEvent])
    (self.clearPaths)
    None)
  (defn clearPaths [self]
    (setv columnIndex (len self.paths))
    (while (>= (setx columnIndex (if (> columnIndex (- 1073741823)) (- columnIndex 1) (if (!= columnIndex (- 2147483648)) (- columnIndex 1) 2147483647))) 0)
      (setv rowIndex (len self.paths))
      (while (>= (setx rowIndex (if (> rowIndex (- 1073741823)) (- rowIndex 1) (if (!= rowIndex (- 2147483648)) (- rowIndex 1) 2147483647))) 0)
        (. (get self.paths columnIndex) (__setitem__ rowIndex (self.basicArrayListUtil.getImmutableInstance)))))
    None)
  (defn reset [self]
    (. (self.getConnectedWaypointList) (clear))
    (self.releaseCachedPaths)
    None)
  (defn visit [self #^ PathFindingLayerInterface unitLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.game.layer.unit.UnitWaypointBehavior [UnitWaypointBehavior])
    (when (!= (get (unitLayer.getGroupInterface) 0) (get (self.ownerLayer.getGroupInterface) 0))
      (return))
    (setv size (. (self.getConnectedWaypointList) (size)))
    (when (> size 0)
      (setv unitWaypointBehavior (unitLayer.getWaypointBehavior))
      (while (> (. (self.getConnectedWaypointList) (size)) 0)
        (setv rtsLayer (. (self.getConnectedWaypointList) (get 0)))
        (if (java_predicate rtsLayer "isDestroyed")
          (. (self.getConnectedWaypointList) (remove rtsLayer))
          (do
            (unitLayer.handleCost self.ownerLayer)
            (unitWaypointBehavior.insertWaypoint 0 rtsLayer)
            (break)))))
    None))

; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.game.layer.unit.UnitWaypointBehavior import UnitWaypointBehavior
; from org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory import PathFindingInfoFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.media.audio.Sound import Sound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator import CustomMapGenerator
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap import RaceTrackGeographicMap
; from org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapExtractedPathsCacheFactory import BasicGeographicMapExtractedPathsCacheFactory
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo import PathFindingInfo
; from org.allbinary.media.graphics.geography.pathfinding.PathGenerator import PathGenerator
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil

