;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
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
; package org.allbinary.game.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory [BasePathFindingInfoFactory])
;1.4.2
(defclass [java_inherited_overloads] PathFindingInfoFactory [BasePathFindingInfoFactory]
  (setv #^ PathFindingInfoFactory instance None)
  (setv #^ int MAX 32768)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "pathFindingInfo" None))
    (. (vars self) (setdefault "pathFinder" None))
    None)
  (defn _init_fields [self]
    (when (not-in "pathFindingInfo" (vars self))
      (setv self.pathFindingInfo None))
    (when (not-in "pathFinder" (vars self))
      (setv self.pathFinder None))
    None)
  (defn [staticmethod] getInstance []
    (return PathFindingInfoFactory.instance))
  (defn [staticmethod] initMax [#^ int max]
    (setv PathFindingInfoFactory.MAX max)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.media.graphics.geography.pathfinding.PathFinder [PathFinder])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory [PathFindingNodeCostInfoFactory])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.pathFindingInfo (PathFindingInfo (PathFindingNodeCostInfoFactory PathFindingInfoFactory.MAX) (BasicArrayListS 1) (BasicArrayListS 1)))
    (setv self.pathFinder (PathFinder))
    None)
  (defn getInstancePathFindingInfo [self #^ BasicGeographicMap geographicMapInterface #^ (get list (get list int)) mapArray]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory [RaceTrackRoadsGeographicMapCellHistoryFactory])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (setv pathFindingInfo (PathFindingInfo (self.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface) (BasicArrayListS 1) (BasicArrayListS 1)))
    (. (RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance) (init))
    (self.init geographicMapInterface pathFindingInfo mapArray)
    (self.pathFinder.init geographicMapInterface)
    (pathFindingInfo.setPathFinder self.pathFinder)
    (return pathFindingInfo))
  (defn init [self #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ (get list (get list int)) mapArray]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (java_super_call (super) "init" geographicMapInterface pathFindingInfo mapArray)
    (self.buildPathFindingNodes geographicMapInterface pathFindingInfo mapArray)
    None)
  (defn buildPathFindingNodesForCellPosition [self #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ (get list (get list int)) mapArray #^ GeographicMapCellPosition cellPosition]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    None)
  (defn buildPathFindingNodes [self #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ (get list (get list int)) mapArray]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (setv geographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv allBinaryTiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv totalColumns (allBinaryTiledLayer.getColumns))
    (setv totalRows (allBinaryTiledLayer.getRows))
    (for [column (range 0 totalColumns)]
      (for [row (range 0 totalRows)]
        (self.buildPathFindingNodesForCellPosition geographicMapInterface pathFindingInfo mapArray (geographicMapCellPositionFactory.getAt column row))))
    None))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory import RaceTrackRoadsGeographicMapCellHistoryFactory
; from org.allbinary.media.graphics.geography.pathfinding.PathFinder import PathFinder
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo import PathFindingInfo
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory import PathFindingNodeCostInfoFactory
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
(defn _PathFindingInfoFactory_instance []
  (return (PathFindingInfoFactory)))

(lazy_static PathFindingInfoFactory "instance" _PathFindingInfoFactory_instance)

