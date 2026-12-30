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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.waypoint.Waypoint [Waypoint])
(defclass [java_inherited_overloads] WorkWaypoint [Waypoint]
  (setv #^ int ID None)
  (defn __init__ [self #^ PathFindingLayerInterface ownerLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.media.audio.WorkSound [WorkSound])
    (. (super) (__init__ ownerLayer (WorkSound.getInstance)))
    None)
  (defn visit [self #^ UnitLayer unitLayer]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition [GeologicalGeographicMapCellPosition])
    (import org.allbinary.game.layer.geological.resources.GeologicalResource [GeologicalResource])
    (import org.allbinary.game.layer.unit.UnitLayer [UnitLayer])
    (import org.allbinary.game.layer.unit.UnitWaypointBehavior [UnitWaypointBehavior])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (when (!= (get (unitLayer.getGroupInterface) 0) (get (self.ownerLayer.getGroupInterface) 0))
      (return))
    (setv size (. (self.getConnectedWaypointList) (size)))
    (when (> size 0)
      (setv occupyList (. (self.ownerLayer.getGeographicMapCellPositionArea) (getOccupyingGeographicMapCellPositionList)))
      (setv outOfResources True)
      (setv geologicalGeographicMapCellPosition None)
      (setv geologicalResource None)
      (setv index (occupyList.size))
      (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
        (setv geologicalGeographicMapCellPosition (occupyList.get index))
        (setv geologicalResource (geologicalGeographicMapCellPosition.getGeologicalResource))
        (when (>= (geologicalResource.getTotal) 1)
          (setv outOfResources False)
          (setv maxResourceLoad (int (unitLayer.getMaxResourceLoad)))
          (geologicalResource.remove maxResourceLoad)
          (unitLayer.setLoad maxResourceLoad)))
      (setv waypointInfoHudPaintable (self.ownerLayer.getHudPaintable))
      (when (is self.ownerLayer (waypointInfoHudPaintable.getRtsLayer))
        (waypointInfoHudPaintable.updateSelectionInfo))
      (when (not outOfResources)
        (setv unitWaypointBehavior (unitLayer.getWaypointBehavior))
        (setv rtsLayer None)
        (while (> (. (self.getConnectedWaypointList) (size)) 0)
          (setv rtsLayer (. (self.getConnectedWaypointList) (get 0)))
          (if (java_predicate rtsLayer "isDestroyed")
            (. (self.getConnectedWaypointList) (remove rtsLayer))
            (do
              (unitWaypointBehavior.insertWaypoint 0 rtsLayer)
              (break))))))
    None)
  (defn getType [self]
    (return 2)))

; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition import GeologicalGeographicMapCellPosition
; from org.allbinary.game.layer.geological.resources.GeologicalResource import GeologicalResource
; from org.allbinary.game.layer.unit.UnitLayer import UnitLayer
; from org.allbinary.game.layer.unit.UnitWaypointBehavior import UnitWaypointBehavior
; from org.allbinary.media.audio.WorkSound import WorkSound
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
(defn _WorkWaypoint_ID []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 25))))

(lazy_static WorkWaypoint "ID" _WorkWaypoint_ID)

