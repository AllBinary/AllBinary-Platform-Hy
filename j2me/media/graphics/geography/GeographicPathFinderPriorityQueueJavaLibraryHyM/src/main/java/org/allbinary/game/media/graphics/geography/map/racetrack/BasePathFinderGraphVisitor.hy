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
(import org.allbinary.media.graphics.geography.pathfinding.PathFinderGraphVisitorBase [PathFinderGraphVisitorBase])
;1.4.2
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
  (defn visit [self #^ object graph #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn fixPath [self #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList #^ BasicArrayList pathList]
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode [PathFindingNode])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv startPathFindingNode None)
    (for [index (range (if (and (<= (setx _jw (- (startPathFindingNodeList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv startPathFindingNode (startPathFindingNodeList.get index))
      (pathList.remove startPathFindingNode.geographicMapCellPosition)
      (pathList.addAt 0 startPathFindingNode.geographicMapCellPosition))
    None)
  (defn isValid [self #^ object graphPath]
    (return False))
  (defn getInvalidReason [self #^ object graphPath]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING))))

; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingNode import PathFindingNode
; from org.allbinary.util.BasicArrayList import BasicArrayList

