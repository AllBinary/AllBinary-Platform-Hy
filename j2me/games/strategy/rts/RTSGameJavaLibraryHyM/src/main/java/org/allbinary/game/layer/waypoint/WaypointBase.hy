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
; package org.allbinary.game.layer.waypoint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.util.event.EventListenerInterface [EventListenerInterface])
(defclass WaypointBase [EventListenerInterface]
  (setv #^ WaypointBase NULL_WAYPOINT_BASE None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.connectedWaypointList (BasicArrayListD))
    (when (not-in "sound" (vars self))
      (setv self.sound None))
    (setv self.allBinaryGameLayerManagerP (AllBinaryGameLayerManager.getNullInstance))
    None)
  (defn __init__ [self #^ Sound sound]
    (import org.allbinary.media.audio.Sound [Sound])
    (__class__._init_fields self)
    (setv self.sound sound)
    None)
  (defn getSound [self]
    (import org.allbinary.media.audio.Sound [Sound])
    (return self.sound))
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (setv self.allBinaryGameLayerManagerP allBinaryGameLayerManager)
    None)
  (defn getConnectedWaypointList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.connectedWaypointList))
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn getPathFindingInfo [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (raise (RuntimeError)))
  (defn getPathsList [self #^ GeographicMapCellPosition geographicMapCellPosition #^ PathFindingInfo pathFindingInfo #^ MultipassState multipassState]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.MultipassState [MultipassState])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn getPathsListRunnable [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn getPathsListFromCacheOnly [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn visit [self #^ PathFindingLayerInterface unitLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn reset [self]
    None)
  (defn getType [self]
    (return 0)))

; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.media.audio.NoSound import NoSound
; from org.allbinary.media.audio.Sound import Sound
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.pathfinding.MultipassState import MultipassState
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo import PathFindingInfo
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _WaypointBase_NULL_WAYPOINT_BASE []
  (import org.allbinary.media.audio.NoSound [NoSound])
  (return (WaypointBase (NoSound.getInstance))))

(lazy_static WaypointBase "NULL_WAYPOINT_BASE" _WaypointBase_NULL_WAYPOINT_BASE)

