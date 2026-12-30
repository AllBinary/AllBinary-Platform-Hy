; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.tick.TickableInterface [TickableInterface])
(defclass WaypointBehaviorBase [TickableInterface]
  (defn _init_fields [self]
    (import org.allbinary.game.layer.waypoint.WaypointBase [WaypointBase])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (when (not-in "ownedWaypointList" (vars self))
      (setv self.ownedWaypointList None))
    (setv self.waypointOverridesAttacking True)
    (setv self.waypoint WaypointBase.NULL_WAYPOINT_BASE)
    (setv self.steeringVisitorList (BasicArrayListD))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (__class__._init_fields self)
    (setv self.ownedWaypointList (BasicArrayListS 1))
    None)
  (defn getName [self]
    (return (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self)))))
  (defn isRunning [self]
    (return False))
  (defn processTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn getOwnedWaypointList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.ownedWaypointList))
  (defn getWaypoint [self]
    (import org.allbinary.game.layer.waypoint.WaypointBase [WaypointBase])
    (return self.waypoint))
  (defn setWaypoint [self #^ WaypointBase waypoint]
    (import org.allbinary.game.layer.waypoint.WaypointBase [WaypointBase])
    (setv self.waypoint waypoint)
    None)
  (defn getSteeringVisitorList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.steeringVisitorList))
  (defn getMovementLogicAsString [self]
    (raise (RuntimeError)))
  (defn isWaypointListEmptyOrOnlyTargets [self]
    (raise (RuntimeError)))
  (defn isInSensorRange [self #^ CollidableDestroyableDamageableLayer layerInterface #^ int targetDistance]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (raise (RuntimeError)))
  (defn getCurrentTargetLayerInterface [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (raise (RuntimeError)))
  (defn getCurrentTargetingStateString [self]
    (raise (RuntimeError)))
  (defn isTrackingWaypoint [self]
    (raise (RuntimeError)))
  (defn getCurrentPathGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getCurrentGeographicMapCellHistory [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (raise (RuntimeError)))
  (defn isWaypointOverridesAttacking [self]
    (return self.waypointOverridesAttacking))
  (defn getNextUnvisitedPathGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn needToMove [self]
    (raise (RuntimeError)))
  (defn setWaypointPathsList [self #^ BasicArrayList waypointPathsList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn getWaypointPathsList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn setTarget [self #^ PathFindingLayerInterface layerInterface]
    (raise (RuntimeError)))
  (defn setTargetWithDistance [self #^ PathFindingLayerInterface layerInterface #^ int anotherTargetDistance]
    (raise (RuntimeError)))
  (defn clearTarget [self]
    (raise (RuntimeError)))
  (defn updatePathOnTargetMove [self #^ str reason]
    None))

; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.game.layer.waypoint.WaypointBase import WaypointBase
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayListS import BasicArrayListS

