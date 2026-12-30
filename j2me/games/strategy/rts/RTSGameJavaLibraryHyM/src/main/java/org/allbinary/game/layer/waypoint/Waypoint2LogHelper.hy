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
(defclass Waypoint2LogHelper []
  (setv #^ Waypoint2LogHelper instance None)
  (defn [staticmethod] getInstance []
    (return Waypoint2LogHelper.instance))
  (defn initRange [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ int closeRange #^ int sensorRange]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn processPossibleTarget [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior2 #^ PathFindingLayerInterface layerInterface #^ int anotherTargetDistance #^ bool isShorterThanCurrentTargetDistance #^ bool isCurrentTargetDestroyed]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processSetTarget [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior2 #^ PathFindingLayerInterface layerInterface #^ int anotherTargetDistance]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processPossibleTargetCloser [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior2 #^ PathFindingLayerInterface layerInterface #^ int anotherTargetDistance]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn setTarget [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior2 #^ PathFindingLayerInterface layerInterface #^ int anotherTargetDistance]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn setTargetPath [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn setTargetPathIgnoreNewPath [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior2]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processWaypoint [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior2 #^ PathFindingLayerInterface targetLayer #^ int size]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processWaypointTracked [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior2]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn processWaypointTrackedVisit [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn processWaypointTrackedWithoutProgress [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ str reason]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn wander [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn targetDestroyed [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn processTargeting [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ int dx #^ int dy]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn processTargetingNonWayPoint [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ int dx #^ int dy]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn removeWaypoint [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior2 #^ PathFindingLayerInterface waypointLayer #^ str reason]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn removeWaypointList [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior2 #^ BasicArrayList list_]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn removeWaypointClear [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn clearTarget [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn addWaypointFromUser [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ PathFindingLayerInterface advancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn targetMovedSoRetarget [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None))

; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.WaypointBehaviorBase import WaypointBehaviorBase
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _Waypoint2LogHelper_instance []
  (return (Waypoint2LogHelper)))

(lazy_static Waypoint2LogHelper "instance" _Waypoint2LogHelper_instance)

