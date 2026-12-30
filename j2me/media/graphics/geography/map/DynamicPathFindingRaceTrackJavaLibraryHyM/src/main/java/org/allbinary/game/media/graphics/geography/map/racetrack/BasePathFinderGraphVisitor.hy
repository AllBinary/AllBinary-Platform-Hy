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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase [PathFinderGraphVisitorBase])
(defclass [java_inherited_overloads] BasePathFinderGraphVisitor [PathFinderGraphVisitorBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "geographicMapInterface" None))
    (. (vars self) (setdefault "edgeMinimum" 0))
    (. (vars self) (setdefault "minPathWeight" 0))
    (. (vars self) (setdefault "maxPathWeight" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "geographicMapInterface" (vars self))
      (setv self.geographicMapInterface None))
    (when (not-in "edgeMinimum" (vars self))
      (setv self.edgeMinimum 0))
    (when (not-in "minPathWeight" (vars self))
      (setv self.minPathWeight 0))
    (when (not-in "maxPathWeight" (vars self))
      (setv self.maxPathWeight 0))
    None)
  (defn __init__ [self #^ BasicGeographicMap geographicMapInterface #^ int edgeMinimum #^ int minPathWeight #^ int maxPathWeight]
    (__class__._java_defaults self)
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.geographicMapInterface geographicMapInterface)
    (setv self.edgeMinimum edgeMinimum)
    (setv self.minPathWeight minPathWeight)
    (setv self.maxPathWeight maxPathWeight)
    None)
  (defn visit [self #^ SimpleWeightedGraph graph #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList]
    (import org.jgrapht.graph.SimpleWeightedGraph [SimpleWeightedGraph])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn fixPath [self #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList #^ BasicArrayList pathList]
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode [PathFindingNode])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (for [index (range (if (and (<= (setx _jw (- (startPathFindingNodeList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv startPathFindingNode (startPathFindingNodeList.get index))
      (pathList.remove startPathFindingNode.geographicMapCellPosition)
      (pathList.addAt 0 startPathFindingNode.geographicMapCellPosition))
    None)
  (defn isValid [self #^ GraphPath graphPath]
    (import org.jgrapht.GraphPath [GraphPath])
    (if (and (> (. (graphPath.getEdgeList) (size)) self.edgeMinimum) (< (graphPath.getWeight) self.maxPathWeight) (> (graphPath.getWeight) self.minPathWeight))
      (return True)
      (return False))
    None)
  (defn getInvalidReason [self #^ GraphPath graphPath]
    (import org.jgrapht.GraphPath [GraphPath])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (when (< (. (graphPath.getEdgeList) (size)) self.edgeMinimum)
      (stringBuffer.append (+ "Ignoring Small: " (str (. (graphPath.getEdgeList) (size))))))
    (when (<= (graphPath.getWeight) self.minPathWeight)
      (stringBuffer.append (+ " Low Weighted Path: " (java_str (graphPath.getWeight)))))
    (when (>= (graphPath.getWeight) self.maxPathWeight)
      (stringBuffer.append (+ " To High Weighted Path: " (java_str (graphPath.getWeight)))))
    (return (str stringBuffer))))

; from org.jgrapht.GraphPath import GraphPath
; from org.jgrapht.graph.SimpleWeightedGraph import SimpleWeightedGraph
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingNode import PathFindingNode
; from org.allbinary.util.BasicArrayList import BasicArrayList

