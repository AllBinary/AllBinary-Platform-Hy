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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.media.graphics.geography.pathfinding.PathFindingNode [PathFindingNode])
(defclass [java_inherited_overloads] PathFindingNodeCost [#* (java_bases PathFindingNode object)]
  (setv #^ (get list (get list PathFindingNodeCost)) NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY (lfor _ (range 0) (* [None] 0)))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonSeps" None))
    (. (vars self) (setdefault "pathFindingNodeCostInfoP" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.commonSeps (CommonSeps.getInstance))
    (when (not-in "pathFindingNodeCostInfoP" (vars self))
      (setv self.pathFindingNodeCostInfoP None))
    None)
  (defn __init__ [self #^ object parent #^ GeographicMapCellPosition geographicMapCellPosition #^ PathFindingNodeCostInfo pathFindingNodeCostInfo]
    (__class__._java_defaults self)
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (. (super) (__init__ parent geographicMapCellPosition))
    (__class__._init_fields self)
    (setv self.pathFindingNodeCostInfoP pathFindingNodeCostInfo)
    (when (is self.geographicMapCellPosition None)
      (raise (Exception "No GeographicMapCellPosition")))
    (when (is (self.getPathFindingNodeCostInfo) None)
      (raise (Exception "No PathFindingNodeCostInfo")))
    None)
  (defn getPathFindingNodeCostInfo [self]
    (return self.pathFindingNodeCostInfoP))
  (defn setPathFindingNodeCostInfo [self #^ PathFindingNodeCostInfo pathFindingNodeCostInfo]
    (setv self.pathFindingNodeCostInfoP pathFindingNodeCostInfo)
    None)
  (defn compareTo [self #^ PathFindingNodeCost pathFindingNodeCost]
    (return (self.pathFindingNodeCostInfoP.compareTo pathFindingNodeCost.pathFindingNodeCostInfoP)))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))))
    (stringBuffer.append (. (CommonLabels.getInstance) COLON_SEP))
    (stringBuffer.append (str (self.getPathFindingNodeCostInfo)))
    (stringBuffer.append " Path: ")
    (stringBuffer.append (str self.geographicMapCellPosition))
    (setv pathFindingNode self.parent)
    (while (is-not pathFindingNode None)
      (stringBuffer.append (str pathFindingNode.geographicMapCellPosition))
      (stringBuffer.append self.commonSeps.SPACE)
      (setv pathFindingNode pathFindingNode.parent))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.string.CommonLabels import CommonLabels

