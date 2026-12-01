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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass Waypoint2LogHelper []
  (setv #^ Waypoint2LogHelper instance None)
  (defn [staticmethod] getInstance []
    (return Waypoint2LogHelper.instance))
  (defn initRange [self associatedAdvancedRTSGameLayer closeRange sensorRange]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn processPossibleTarget [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance isShorterThanCurrentTargetDistance isCurrentTargetDestroyed]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processSetTarget [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processPossibleTargetCloser [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn setTarget [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 layerInterface anotherTargetDistance]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn setTargetPath [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn setTargetPathIgnoreNewPath [self associatedAdvancedRTSGameLayer unitWaypointBehavior2]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processWaypoint [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 targetLayer size]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processWaypointTracked [self associatedAdvancedRTSGameLayer unitWaypointBehavior2]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processWaypointTrackedVisit [self associatedAdvancedRTSGameLayer geographicMapCellPosition]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn processWaypointTrackedWithoutProgress [self associatedAdvancedRTSGameLayer reason]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn wander [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn targetDestroyed [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn processTargeting [self associatedAdvancedRTSGameLayer dx dy]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn processTargetingNonWayPoint [self associatedAdvancedRTSGameLayer dx dy]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn removeWaypoint [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 waypointLayer reason]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn removeWaypointList [self associatedAdvancedRTSGameLayer unitWaypointBehavior2 list_]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn removeWaypointClear [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn clearTarget [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn addWaypointFromUser [self associatedAdvancedRTSGameLayer advancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn targetMovedSoRetarget [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None))

; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.WaypointBehaviorBase import WaypointBehaviorBase
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _Waypoint2LogHelper_instance []
  (return (Waypoint2LogHelper)))

(lazy_static Waypoint2LogHelper "instance" _Waypoint2LogHelper_instance)

