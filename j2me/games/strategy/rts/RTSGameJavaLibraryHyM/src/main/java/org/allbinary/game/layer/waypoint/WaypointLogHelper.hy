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
(defclass WaypointLogHelper []
  (setv #^ WaypointLogHelper instance None)
  (defn [staticmethod] getInstance []
    (return WaypointLogHelper.instance))
  (defn onWaypointEvent [self associatedAdvancedRTSGameLayer advancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn addWaypointFromBuilding [self associatedAdvancedRTSGameLayer advancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn addWaypointFromBuildingList [self associatedAdvancedRTSGameLayer advancedRTSGameLayer list_]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn insertWaypoint [self associatedAdvancedRTSGameLayer index rtsLayer waypointName]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    None)
  (defn insertWaypointList [self associatedAdvancedRTSGameLayer index rtsLayer waypointName list_]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn setRandomGeographicMapCellHistoryList [self associatedAdvancedRTSGameLayer pathsList]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn moveAwayFromBuilding [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn needToMove [self associatedAdvancedRTSGameLayer unitWaypointBehavior]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn setRandomGeographicMapCellHistory [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn setCurrentPathGeographicMapCellPosition [self associatedAdvancedRTSGameLayer existingCurrentPathGeographicMapCellPosition currentPathGeographicMapCellPosition]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn setNextUnvisitedPathGeographicMapCellPosition [self associatedAdvancedRTSGameLayer existingNextUnvisitedPathGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None))

; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.WaypointBehaviorBase import WaypointBehaviorBase
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _WaypointLogHelper_instance []
  (return (WaypointLogHelper)))

(lazy_static WaypointLogHelper "instance" _WaypointLogHelper_instance)

