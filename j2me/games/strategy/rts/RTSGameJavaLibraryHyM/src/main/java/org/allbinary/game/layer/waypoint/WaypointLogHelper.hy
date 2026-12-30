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
(defclass WaypointLogHelper []
  (setv #^ WaypointLogHelper instance None)
  (defn [staticmethod] getInstance []
    (return WaypointLogHelper.instance))
  (defn onWaypointEvent [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ PathFindingLayerInterface advancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn addWaypointFromBuilding [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ PathFindingLayerInterface advancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn addWaypointFromBuildingList [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ PathFindingLayerInterface advancedRTSGameLayer #^ BasicArrayList list_]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn insertWaypoint [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ int index #^ CollidableDestroyableDamageableLayer rtsLayer #^ str waypointName]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    None)
  (defn insertWaypointList [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ int index #^ CollidableDestroyableDamageableLayer rtsLayer #^ str waypointName #^ BasicArrayList list_]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn setRandomGeographicMapCellHistoryList [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ BasicArrayList pathsList]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn moveAwayFromBuilding [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn needToMove [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ WaypointBehaviorBase unitWaypointBehavior]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    None)
  (defn setRandomGeographicMapCellHistory [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn setCurrentPathGeographicMapCellPosition [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ GeographicMapCellPosition existingCurrentPathGeographicMapCellPosition #^ GeographicMapCellPosition currentPathGeographicMapCellPosition]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn setNextUnvisitedPathGeographicMapCellPosition [self #^ PathFindingLayerInterface associatedAdvancedRTSGameLayer #^ GeographicMapCellPosition existingNextUnvisitedPathGeographicMapCellPosition #^ GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition]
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

