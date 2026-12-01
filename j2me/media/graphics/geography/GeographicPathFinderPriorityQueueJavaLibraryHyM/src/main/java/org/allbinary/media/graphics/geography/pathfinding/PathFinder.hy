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
; package org.allbinary.media.graphics.geography.pathfinding
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase [GeographicPathFinderBase])
(defclass [java_inherited_overloads] PathFinder [GeographicPathFinderBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicArrayListUtil" None))
    (. (vars self) (setdefault "mathUtil" None))
    (. (vars self) (setdefault "openPriorityQueue" None))
    (. (vars self) (setdefault "closedSet" None))
    (. (vars self) (setdefault "geographicMapInterface" None))
    (. (vars self) (setdefault "costArray" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (import org.allbinary.util.ABHashSet [ABHashSet])
    (import org.allbinary.util.ABPriorityQueue [ABPriorityQueue])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    (setv self.mathUtil (MathUtil.getInstance))
    (setv self.openPriorityQueue (ABPriorityQueue))
    (setv self.closedSet (ABHashSet))
    (setv self.geographicMapInterface (. (NullUtil.getInstance) NULL_OBJECT))
    (setv self.costArray PathFindingNodeCost.NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn init [self geographicMapInterface]
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost [PathFindingNodeCost])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfo [PathFindingNodeCostInfo])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (setv self.geographicMapInterface geographicMapInterface)
    (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv self.costArray (lfor _ (range (tiledLayer.getColumns)) (* [None] (tiledLayer.getRows))))
    (setv basicGeographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv node None)
    (setv sizeX (len self.costArray))
    (setv sizeY (len (get self.costArray 0)))
    (for [column (range 0 sizeX)]
      (for [row (range 0 sizeY)]
        (setv geographicMapCellType (geographicMapInterface.getCellTypeAt (basicGeographicMapCellPositionFactory.getAt column row)))
        (setv raceTrackGeographicMapCellType geographicMapCellType)
        (setv node (PathFindingNodeCost (. (NullUtil.getInstance) NULL_OBJECT) (basicGeographicMapCellPositionFactory.getAt column row) (PathFindingNodeCostInfo (int (raceTrackGeographicMapCellType.getTravelCost)) (- 1))))
        (setv (get (get self.costArray column) row) node)))
    None)
  (defn searchTotalPath [self startPathFindingNodeList endPathFindingNodeList totalPaths]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (return (self.search (startPathFindingNodeList.get 0) (endPathFindingNodeList.get 0)))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "search" e)
        (return (self.basicArrayListUtil.getImmutableInstance))))
    None)
  (defn searchTotalPathN [self startPathFindingNodeList endPathFindingNodeList totalPaths multipassState]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (cond
      (= multipassState.step 0)
        (+= multipassState.step 1)
      (= multipassState.step 1)
        (self.searchStart (startPathFindingNodeList.get 0) (endPathFindingNodeList.get 0) multipassState)
      (= multipassState.step 2)
        (return (self.searchN (startPathFindingNodeList.get 0) (endPathFindingNodeList.get 0) multipassState)))
    (return (self.basicArrayListUtil.getImmutableInstance)))
  (defn search [self startPathFindingNode endPathFindingNode]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv list_ (self.findPath startPathFindingNode.geographicMapCellPosition endPathFindingNode.geographicMapCellPosition))
    (setv pathList (BasicArrayListD))
    (pathList.add list_)
    (return pathList))
  (defn searchStart [self startPathFindingNode endPathFindingNode multipassState]
    (self.findPathStart startPathFindingNode.geographicMapCellPosition endPathFindingNode.geographicMapCellPosition multipassState)
    None)
  (defn searchN [self startPathFindingNode endPathFindingNode multipassState]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv list_ (self.findPathEnd startPathFindingNode.geographicMapCellPosition endPathFindingNode.geographicMapCellPosition multipassState))
    (when (is list_ None)
      (return (self.basicArrayListUtil.getImmutableInstance)))
    (setv pathList (BasicArrayListD))
    (pathList.add list_)
    (setv multipassState.iteration 0)
    (setv multipassState.step 0)
    (return pathList))
  (defn findPath [self start target]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.openPriorityQueue.clear)
    (self.closedSet.clear)
    (setv discoveryCalculation 0)
    (setv node None)
    (setv targetColumn (target.getColumn))
    (setv targetRow (target.getRow))
    (setv sizeX (len self.costArray))
    (setv sizeY (len (get self.costArray 0)))
    (for [column (range 0 sizeX)]
      (for [row (range 0 sizeY)]
        (setv discoveryCalculation (+ (int (self.mathUtil.abs (- column targetColumn))) (self.mathUtil.abs (- row targetRow))))
        (setv node (get (get self.costArray column) row))
        (setv node.pathFindingNodeCostInfoP.totalCostP 0)
        (setv node.pathFindingNodeCostInfoP.costToEndP discoveryCalculation)))
    (setv startNode (get (get self.costArray (start.getColumn)) (start.getRow)))
    (self.openPriorityQueue.add startNode)
    (setv geographicMapInterface self.geographicMapInterface)
    (setv basicGeographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv allBinaryTiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv targetNode (get (get self.costArray (target.getColumn)) (target.getRow)))
    (setv current None)
    (while True
      (setv current (self.openPriorityQueue.poll))
      (self.closedSet.add current)
      (when (java_equals current targetNode)
        (return (self.extractPath start current)))
      (setv neighbor None)
      (setv neighborInfo None)
      (setv calculatedCost 0)
      (for [column (range (- (current.geographicMapCellPosition.getColumn) 1) (+ (current.geographicMapCellPosition.getColumn) 2))]
        (for [row (range (- (current.geographicMapCellPosition.getRow) 1) (+ (current.geographicMapCellPosition.getRow) 2))]
          (when (and (> column 0) (> row 0) (< column (allBinaryTiledLayer.getColumns)) (< row (allBinaryTiledLayer.getRows)) (geographicMapInterface.isOnMap (basicGeographicMapCellPositionFactory.getAt column row)))
            (setv neighbor (get (get self.costArray column) row))
            (when (self.closedSet.contains neighbor)
              (continue))
            (setv neighborInfo neighbor.pathFindingNodeCostInfoP)
            (setv calculatedCost (+ neighborInfo.costToEndP neighborInfo.costFromStartP current.pathFindingNodeCostInfoP.totalCostP))
            (when (or (< calculatedCost neighborInfo.totalCostP) (not (self.openPriorityQueue.contains neighbor)))
              (setv neighborInfo.totalCostP calculatedCost)
              (setv neighbor.parent current)
              (when (not (self.openPriorityQueue.contains neighbor))
                (when (geographicMapInterface.isOfFourDirections current.geographicMapCellPosition neighbor.geographicMapCellPosition)
                  (self.openPriorityQueue.add neighbor)))))))
      (when (not (not (java_predicate self.openPriorityQueue "isEmpty")))
        (break)))
    (raise (RuntimeError)))
  (defn findPathStart [self start target multipassState]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (self.openPriorityQueue.clear)
    (self.closedSet.clear)
    (setv discoveryCalculation 0)
    (setv node None)
    (setv targetColumn (target.getColumn))
    (setv targetRow (target.getRow))
    (setv sizeX (len self.costArray))
    (setv sizeY (len (get self.costArray 0)))
    (for [column (range 0 sizeX)]
      (for [row (range 0 sizeY)]
        (setv discoveryCalculation (+ (int (self.mathUtil.abs (- column targetColumn))) (self.mathUtil.abs (- row targetRow))))
        (setv node (get (get self.costArray column) row))
        (setv node.pathFindingNodeCostInfoP.totalCostP 0)
        (setv node.pathFindingNodeCostInfoP.costToEndP discoveryCalculation)))
    (setv startNode (get (get self.costArray (start.getColumn)) (start.getRow)))
    (self.openPriorityQueue.add startNode)
    (+= multipassState.step 1)
    None)
  (defn findPathEnd [self start target multipassState]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv geographicMapInterface self.geographicMapInterface)
    (setv basicGeographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv allBinaryTiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv targetNode (get (get self.costArray (target.getColumn)) (target.getRow)))
    (setv current None)
    (setv total 0)
    (while True
      (setv current (self.openPriorityQueue.poll))
      (self.closedSet.add current)
      (when (java_equals current targetNode)
        (return (self.extractPath start current)))
      (setv neighbor None)
      (setv neighborInfo None)
      (setv calculatedCost 0)
      (for [column (range (- (current.geographicMapCellPosition.getColumn) 1) (+ (current.geographicMapCellPosition.getColumn) 2))]
        (for [row (range (- (current.geographicMapCellPosition.getRow) 1) (+ (current.geographicMapCellPosition.getRow) 2))]
          (when (and (> column 0) (> row 0) (< column (allBinaryTiledLayer.getColumns)) (< row (allBinaryTiledLayer.getRows)) (geographicMapInterface.isOnMap (basicGeographicMapCellPositionFactory.getAt column row)))
            (setv neighbor (get (get self.costArray column) row))
            (when (self.closedSet.contains neighbor)
              (continue))
            (setv neighborInfo neighbor.pathFindingNodeCostInfoP)
            (setv calculatedCost (+ neighborInfo.costToEndP neighborInfo.costFromStartP current.pathFindingNodeCostInfoP.totalCostP))
            (when (or (< calculatedCost neighborInfo.totalCostP) (not (self.openPriorityQueue.contains neighbor)))
              (setv neighborInfo.totalCostP calculatedCost)
              (setv neighbor.parent current)
              (when (not (self.openPriorityQueue.contains neighbor))
                (when (geographicMapInterface.isOfFourDirections current.geographicMapCellPosition neighbor.geographicMapCellPosition)
                  (self.openPriorityQueue.add neighbor)))))))
      (+= total 1)
      (when (> total 10)
        (return (self.basicArrayListUtil.getImmutableInstance)))
      (when (not (not (java_predicate self.openPriorityQueue "isEmpty")))
        (break)))
    (raise (RuntimeError)))
  (defn extractPath [self start current]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv path (BasicArrayListD))
    (while (!= current.parent (. (NullUtil.getInstance) NULL_OBJECT))
      (path.add current.geographicMapCellPosition)
      (setv current current.parent))
    (path.add start)
    (self.basicArrayListUtil.reverse path)
    (return path)))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.MathUtil import MathUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType import RaceTrackGeographicMapCellType
; from org.allbinary.util.ABHashSet import ABHashSet
; from org.allbinary.util.ABPriorityQueue import ABPriorityQueue
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCost [PathFindingNodeCost])

