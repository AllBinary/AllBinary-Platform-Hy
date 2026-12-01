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
; package org.allbinary.media.graphics.geography.pathfinding
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase [PathFindingNodeCostInfoFactoryBase])
(defclass [java_inherited_overloads] PathFindingNodeCostInfoFactory [PathFindingNodeCostInfoFactoryBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "pathFindingNodeCostInfoAdjacencyList" None))
    None)
  (defn _init_fields [self]
    (when (not-in "pathFindingNodeCostInfoAdjacencyList" (vars self))
      (setv self.pathFindingNodeCostInfoAdjacencyList None))
    None)
  (defn __init__ [self max]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.pathFindingNodeCostInfoAdjacencyList (lfor _ (range max) (* [None] max)))
    None)
  (defn create [self geographicMapInterface goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (self.getInstance goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd)
    None)
  (defn getInstance_j4 [self goingToGeographicMapCellPosition geographicMapCellPosition costFromStart costToEnd]
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo [PathFindingNodeCostInfo])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv pathFindingNodeCostInfo (self.getInstance goingToGeographicMapCellPosition geographicMapCellPosition))
    (if (is pathFindingNodeCostInfo None)
      (do
        (setv pathFindingNodeCostInfo (PathFindingNodeCostInfo costFromStart costToEnd))
        (pathFindingNodeCostInfo.setCalculatedTotalCost)
        (setv (get (get self.pathFindingNodeCostInfoAdjacencyList (geographicMapCellPosition.getId)) (goingToGeographicMapCellPosition.getId)) pathFindingNodeCostInfo))
      (do
        (pathFindingNodeCostInfo.setCostFromStart costFromStart)
        (pathFindingNodeCostInfo.setCostToEnd costToEnd)
        (pathFindingNodeCostInfo.setCalculatedTotalCost)))
    (return pathFindingNodeCostInfo))
  (defn getInstance_j2 [self goingToFromGeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return (get (get self.pathFindingNodeCostInfoAdjacencyList (geographicMapCellPosition.getId)) (goingToFromGeographicMapCellPosition.getId))))
  (defn getInstance [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args))))
  (defn getTotalCost [self geographicMapInterface comingFromGeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return (. (self.getInstance comingFromGeographicMapCellPosition geographicMapCellPosition) totalCostP))))

; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition

