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
(import org.allbinary.media.graphics.geography.map.racetrack.BasePathFindingInfoFactory [BasePathFindingInfoFactory])
(defclass [java_inherited_overloads] PathFindingInfoFactory [BasePathFindingInfoFactory]
  (setv #^ PathFindingInfoFactory instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "MAX_DIRECTIONS" 0))
    (. (vars self) (setdefault "pathFindingInfo" None))
    (. (vars self) (setdefault "basicGeographicMapGraph" None))
    (. (vars self) (setdefault "basicGeographicMapPathFinder" None))
    (. (vars self) (setdefault "pathFinderGraphVisitorFactoryInterface" None))
    None)
  (defn _init_fields [self]
    (setv self.MAX_DIRECTIONS 4)
    (when (not-in "pathFindingInfo" (vars self))
      (setv self.pathFindingInfo None))
    (when (not-in "basicGeographicMapGraph" (vars self))
      (setv self.basicGeographicMapGraph None))
    (when (not-in "basicGeographicMapPathFinder" (vars self))
      (setv self.basicGeographicMapPathFinder None))
    (when (not-in "pathFinderGraphVisitorFactoryInterface" (vars self))
      (setv self.pathFinderGraphVisitorFactoryInterface None))
    None)
  (defn [staticmethod] getInstance []
    (return PathFindingInfoFactory.instance))
  (defn [staticmethod] initMax [#^ int max]
    (import org.allbinary.game.media.graphics.geography.map.racetrack.SimplePathFinderGraphVisitorFactory [SimplePathFinderGraphVisitorFactory])
    (setv PathFindingInfoFactory.instance (PathFindingInfoFactory (SimplePathFinderGraphVisitorFactory 1 1 2147483647) max))
    None)
  (defn __init__ [self #^ PathFinderGraphVisitorFactoryBase pathFinderGraphVisitorFactoryInterface #^ int max]
    (__class__._java_defaults self)
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapGraph [BasicGeographicMapGraph])
    (import org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapPathFinder [BasicGeographicMapPathFinder])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorFactoryBase [PathFinderGraphVisitorFactoryBase])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory [PathFindingNodeCostInfoFactory])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv commonStrings (CommonStrings.getInstance))
    (PreLogUtil.put "Using Dynamic Path Finding" self commonStrings.GET_INSTANCE)
    (setv self.basicGeographicMapPathFinder (BasicGeographicMapPathFinder max))
    (setv self.pathFindingInfo (PathFindingInfo (PathFindingNodeCostInfoFactory max) (BasicArrayListS 1) (BasicArrayListS 1)))
    (setv self.basicGeographicMapGraph (BasicGeographicMapGraph (self.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface)))
    (setv self.pathFinderGraphVisitorFactoryInterface pathFinderGraphVisitorFactoryInterface)
    None)
  (defn getInstancePathFindingInfo [self #^ BasicGeographicMap geographicMapInterface #^ (get list (get list int)) mapArray]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory [RaceTrackRoadsGeographicMapCellHistoryFactory])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (setv pathFindingInfo (PathFindingInfo (self.pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface) (BasicArrayListS 1) (BasicArrayListS 1)))
    (. (RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance) (init))
    (self.init geographicMapInterface pathFindingInfo mapArray)
    (self.basicGeographicMapPathFinder.init geographicMapInterface self.basicGeographicMapGraph (self.pathFinderGraphVisitorFactoryInterface.getInstance geographicMapInterface))
    (pathFindingInfo.setPathFinder self.basicGeographicMapPathFinder)
    (return pathFindingInfo))
  (defn init [self #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ (get list (get list int)) mapArray]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (java_super_call (super) "init" geographicMapInterface pathFindingInfo mapArray)
    (self.buildPathFindingNodes geographicMapInterface pathFindingInfo mapArray)
    None)
  (defn buildPathFindingNodesForCellPosition [self #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ (get list (get list int)) mapArray #^ GeographicMapCellPosition cellPosition]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil [BasicGeographicMapUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory [GeographicMapCellTypeFactory])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase [PathFindingNodeCostInfoFactoryBase])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (setv geographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv cellTypeId (get (get mapArray (cellPosition.getRow)) (cellPosition.getColumn)))
    (setv geographicMapCellType (. (GeographicMapCellTypeFactory.getInstance) (get (geographicMapInterface.getCellTypeFromMapCellTypeInt cellTypeId))))
    (setv raceTrackGeographicMapCellType geographicMapCellType)
    (setv allBinaryTiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv pathFindingNodeCostInfoFactoryInterface (pathFindingInfo.getPathFindingNodeCostInfoFactoryInterface))
    (setv basicGeographicMapUtil (BasicGeographicMapUtil.getInstance))
    (setv row 0)
    (setv column 0)
    (setv goingToGeographicMapCellPosition None)
    (setv costFromStart 0)
    (setv costToEnd 0)
    (for [index (range 0 self.MAX_DIRECTIONS)]
      (setv row (basicGeographicMapUtil.getBorderingRow index cellPosition))
      (setv column (basicGeographicMapUtil.getBorderingColumn index cellPosition))
      (when (and (< row (allBinaryTiledLayer.getRows)) (< column (allBinaryTiledLayer.getColumns)) (>= row 0) (>= column 0))
        (setv goingToGeographicMapCellPosition (geographicMapCellPositionFactory.getAt column row))
        (setv costFromStart (raceTrackGeographicMapCellType.getTravelCost))
        (setv costToEnd costFromStart)
        (pathFindingNodeCostInfoFactoryInterface.create geographicMapInterface goingToGeographicMapCellPosition cellPosition costFromStart costToEnd)))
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

; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil import BasicGeographicMapUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.GeographicMapCellTypeFactory import GeographicMapCellTypeFactory
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType import RaceTrackGeographicMapCellType
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackRoadsGeographicMapCellHistoryFactory import RaceTrackRoadsGeographicMapCellHistoryFactory
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase import PathFindingNodeCostInfoFactoryBase
; from org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapGraph import BasicGeographicMapGraph
; from org.allbinary.media.graphics.geography.pathfinding.BasicGeographicMapPathFinder import BasicGeographicMapPathFinder
; from org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorFactoryBase import PathFinderGraphVisitorFactoryBase
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo import PathFindingInfo
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactory import PathFindingNodeCostInfoFactory
; from org.allbinary.util.BasicArrayListS import BasicArrayListS

