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
(defclass [java_inherited_overloads] MultipassNoCacheWaypoint [#* (java_bases WaypointBase BuildingEventListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "ownerLayer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "ownerLayer" (vars self))
      (setv self.ownerLayer None))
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
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    None)
  (defn releaseCachedPaths [self]
    None)
  (defn getPathFindingInfo [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory [PathFindingInfoFactory])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator [CustomMapGenerator])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap [RaceTrackGeographicMap])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (setv startGeographicMapCellPosition geographicMapCellPosition)
    (setv endGeographicMapCellPosition (self.getEndGeographicMapCellPosition startGeographicMapCellPosition))
    (when (is endGeographicMapCellPosition None)
      (return PathFindingInfo.NULL_PATH_FINDING_INFO))
    (when (is startGeographicMapCellPosition endGeographicMapCellPosition)
      (if (self.ownerLayer.shouldHandleStartSameAsEnd)
        (return PathFindingInfo.NULL_PATH_FINDING_INFO)
        (raise (Exception (+ "Start should not be End: " (java_str endGeographicMapCellPosition))))))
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
    (return pathFindingInfo))
  (defn getPathsList [self #^ GeographicMapCellPosition geographicMapCellPosition #^ PathFindingInfo pathFindingInfo #^ MultipassState multipassState]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.pathfinding.MultipassState [MultipassState])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.media.graphics.geography.pathfinding.PathGenerator [PathGenerator])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (try
      (when (is pathFindingInfo None)
        (self.logUtil.putF (+ "pathFindingInfo: " (java_str pathFindingInfo)) self "getPathsList")
        (return (. (BasicArrayListUtil.getInstance) (getImmutableInstance))))
      (setv geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
      (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
      (setv list_ (. (PathGenerator.getInstance) (createN geographicMapInterface pathFindingInfo 2 multipassState)))
      (when (and (is-not list_ None) (is-not list_ (. (BasicArrayListUtil.getInstance) (getImmutableInstance))))
        (when (< (list_.size) 1)
          (raise (Exception "Path may have been cleared by clearing caching")))
        (return list_))
      (return (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "getPathsList" e)
        (return (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))))
    None)
  (defn getEndGeographicMapCellPosition [self #^ GeographicMapCellPosition startGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv endList (self.ownerLayer.getEndGeographicMapCellPositionList))
    (setv endGeographicMapCellPosition (. (BasicArrayListUtil.getInstance) (getRandom endList)))
    (when (is startGeographicMapCellPosition endGeographicMapCellPosition)
      (for [index (range (if (and (<= (setx _jw (- (endList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (setv endGeographicMapCellPosition (endList.get index))
        (when (is-not startGeographicMapCellPosition endGeographicMapCellPosition)
          (break))))
    (return endGeographicMapCellPosition))
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onBuildingEvent [self #^ RTSLayerEvent event]
    (import org.allbinary.game.layer.RTSLayerEvent [RTSLayerEvent])
    None)
  (defn reset [self]
    (. (self.getConnectedWaypointList) (clear))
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
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.game.layer.unit.UnitWaypointBehavior import UnitWaypointBehavior
; from org.allbinary.game.media.graphics.geography.map.racetrack.PathFindingInfoFactory import PathFindingInfoFactory
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.media.audio.Sound import Sound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.racetrack.CustomMapGenerator import CustomMapGenerator
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap import RaceTrackGeographicMap
; from org.allbinary.media.graphics.geography.pathfinding.MultipassState import MultipassState
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo import PathFindingInfo
; from org.allbinary.media.graphics.geography.pathfinding.PathGenerator import PathGenerator
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil

