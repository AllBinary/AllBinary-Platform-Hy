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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor [BasePathFinderGraphVisitor])
(defclass [java_inherited_overloads] PathFinderGraphHackVisitor [BasePathFinderGraphVisitor]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #^ BasicGeographicMap geographicMapInterface #^ int edgeMinimum #^ int minPathWeight #^ int maxPathWeight]
    (__class__._java_defaults self)
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (. (super) (__init__ geographicMapInterface edgeMinimum minPathWeight maxPathWeight))
    (__class__._init_fields self)
    None)
  (defn visit [self #^ SimpleWeightedGraph graph #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList]
    (import org.jgrapht.graph.SimpleWeightedGraph [SimpleWeightedGraph])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.fixStart graph startPathFindingNodeList)
    (self.fixEnd graph endPathFindingNodeList)
    (self.fixOverPassEdges graph)
    None)
  (defn fixStart [self #^ (get SimpleWeightedGraph #(CellPosition DefaultWeightedEdge)) graph #^ BasicArrayList startPathFindingNodeList]
    (import org.jgrapht.graph.DefaultWeightedEdge [DefaultWeightedEdge])
    (import org.jgrapht.graph.SimpleWeightedGraph [SimpleWeightedGraph])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode [PathFindingNode])
    (setv geographicMapCellPositionFactory (self.geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv tiledLayer (self.geographicMapInterface.getAllBinaryTiledLayer))
    (for [index (range (if (and (<= (setx _jw (- (startPathFindingNodeList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv startPathFindingNode (startPathFindingNodeList.get index))
      (setv geographicMapCellPosition startPathFindingNode.geographicMapCellPosition)
      (setv column (geographicMapCellPosition.getColumn))
      (setv row (geographicMapCellPosition.getRow))
      (setv nextRow (if (and (<= (setx _jw (+ row 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (when (tiledLayer.isOnTileLayer column nextRow)
        (setv geographicMapCellPositionNeighbor (geographicMapCellPositionFactory.getAt column nextRow))
        (graph.removeEdge geographicMapCellPosition geographicMapCellPositionNeighbor)))
    None)
  (defn fixEnd [self #^ (get SimpleWeightedGraph #(CellPosition DefaultWeightedEdge)) graph #^ BasicArrayList endPathFindingNodeList]
    (import org.jgrapht.graph.DefaultWeightedEdge [DefaultWeightedEdge])
    (import org.jgrapht.graph.SimpleWeightedGraph [SimpleWeightedGraph])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode [PathFindingNode])
    (setv geographicMapCellPositionFactory (self.geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv tiledLayer (self.geographicMapInterface.getAllBinaryTiledLayer))
    (for [index (range (if (and (<= (setx _jw (- (endPathFindingNodeList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv endPathFindingNode (endPathFindingNodeList.get index))
      (setv geographicMapCellPosition endPathFindingNode.geographicMapCellPosition)
      (graph.addVertex geographicMapCellPosition)
      (setv column (geographicMapCellPosition.getColumn))
      (setv row (geographicMapCellPosition.getRow))
      (setv nextRow (if (and (<= (setx _jw (+ row 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (when (tiledLayer.isOnTileLayer column nextRow)
        (setv geographicMapCellPositionNeighbor (geographicMapCellPositionFactory.getAt column nextRow))
        (graph.addEdge geographicMapCellPosition geographicMapCellPositionNeighbor)))
    None)
  (defn fixOverPassEdges [self #^ (get SimpleWeightedGraph #(CellPosition DefaultWeightedEdge)) graph]
    (import org.jgrapht.graph.DefaultWeightedEdge [DefaultWeightedEdge])
    (import org.jgrapht.graph.SimpleWeightedGraph [SimpleWeightedGraph])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap [RaceTrackGeographicMap])
    (setv geographicMapCellPositionFactory (self.geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv raceTrackGeographicMap self.geographicMapInterface)
    (setv CellPositionArray (. (raceTrackGeographicMap.getRaceTrackData) (getOverPassGeographicMapCellPositionArray)))
    (for [index (range (if (and (<= (setx _jw (- (len CellPositionArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv overPassGeographicMapCellPosition (get CellPositionArray index))
      (self.logUtil.putF (+ "Fixing Over Pass: " (java_str (overPassGeographicMapCellPosition.getColumn)) ", " (java_str (overPassGeographicMapCellPosition.getRow))) self "fixOverPassEdges")
      (setv underPassGeographicMapCellPosition (geographicMapCellPositionFactory.getAt (overPassGeographicMapCellPosition.getColumn) (overPassGeographicMapCellPosition.getRow)))
      (setv rightUnderPassGeographicMapCellPosition (geographicMapCellPositionFactory.getAt (+ (overPassGeographicMapCellPosition.getColumn) 1) (overPassGeographicMapCellPosition.getRow)))
      (setv leftUnderPassGeographicMapCellPosition (geographicMapCellPositionFactory.getAt (- (overPassGeographicMapCellPosition.getColumn) 1) (overPassGeographicMapCellPosition.getRow)))
      (graph.removeEdge underPassGeographicMapCellPosition rightUnderPassGeographicMapCellPosition)
      (graph.removeEdge underPassGeographicMapCellPosition leftUnderPassGeographicMapCellPosition)
      (graph.addVertex overPassGeographicMapCellPosition)
      (graph.addEdge overPassGeographicMapCellPosition rightUnderPassGeographicMapCellPosition)
      (graph.addEdge overPassGeographicMapCellPosition leftUnderPassGeographicMapCellPosition))
    None)
  (defn fixPath [self #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList #^ BasicArrayList pathList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil [BasicGeographicMapUtil])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode [PathFindingNode])
    (for [index (range (if (and (<= (setx _jw (- (startPathFindingNodeList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv endPathFindingNode (endPathFindingNodeList.get index))
      (setv startPathFindingNode (startPathFindingNodeList.get index))
      (when (. (BasicGeographicMapUtil.getInstance) (isSameCellPosition startPathFindingNode.geographicMapCellPosition endPathFindingNode.geographicMapCellPosition))
        (when (pathList.remove endPathFindingNode.geographicMapCellPosition)
          (pathList.remove startPathFindingNode.geographicMapCellPosition)
          (pathList.addAt 0 startPathFindingNode.geographicMapCellPosition))))
    (self.removeOverPassEdges pathList)
    None)
  (defn removeOverPassEdges [self #^ BasicArrayList pathList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.CellPosition [CellPosition])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap [RaceTrackGeographicMap])
    (setv geographicMapCellPositionFactory (self.geographicMapInterface.getGeographicMapCellPositionFactory))
    (setv raceTrackGeographicMap self.geographicMapInterface)
    (setv CellPositionArray (. (raceTrackGeographicMap.getRaceTrackData) (getOverPassGeographicMapCellPositionArray)))
    (for [index (range (if (and (<= (setx _jw (- (len CellPositionArray) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv overPassGeographicMapCellPosition (get CellPositionArray index))
      (setv underPassGeographicMapCellPosition (geographicMapCellPositionFactory.getAt (overPassGeographicMapCellPosition.getColumn) (overPassGeographicMapCellPosition.getRow)))
      (setv indexOf (pathList.indexOf overPassGeographicMapCellPosition))
      (when (!= indexOf (- 1))
        (pathList.set indexOf underPassGeographicMapCellPosition)))
    None)
  (defn isValid [self #^ GraphPath graphPath]
    (import org.jgrapht.GraphPath [GraphPath])
    (if (and (> (. (graphPath.getEdgeList) (size)) self.edgeMinimum) (< (graphPath.getWeight) self.maxPathWeight) (> (graphPath.getWeight) self.minPathWeight))
      (return True)
      (return False))
    None))

; from org.jgrapht.GraphPath import GraphPath
; from org.jgrapht.graph.DefaultWeightedEdge import DefaultWeightedEdge
; from org.jgrapht.graph.SimpleWeightedGraph import SimpleWeightedGraph
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.graphics.CellPosition import CellPosition
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapUtil import BasicGeographicMapUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap import RaceTrackGeographicMap
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingNode import PathFindingNode

