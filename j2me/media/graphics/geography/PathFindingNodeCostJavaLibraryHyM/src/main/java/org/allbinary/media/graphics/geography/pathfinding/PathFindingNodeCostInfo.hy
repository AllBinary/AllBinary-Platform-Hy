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
(defclass PathFindingNodeCostInfo [object]
  (defn _init_fields [self]
    (setv self.pathFindingNodeCostInfoData (PathFindingNodeCostInfoData.getInstance))
    (when (not-in "costFromStartP" (vars self))
      (setv self.costFromStartP 0))
    (when (not-in "costToEndP" (vars self))
      (setv self.costToEndP 0))
    (when (not-in "totalCostP" (vars self))
      (setv self.totalCostP 0))
    None)
  (defn __init__ [self costFromStart costToGoal]
    (__class__._init_fields self)
    (setv self.costFromStartP costFromStart)
    (setv self.costToEndP costToGoal)
    (self.setCalculatedTotalCost)
    None)
  (defn setCostToEnd [self costToEnd]
    (setv self.costToEndP costToEnd)
    None)
  (defn setTotalCost [self totalCost]
    (setv self.totalCostP totalCost)
    None)
  (defn setCalculatedTotalCost [self]
    (setv self.totalCostP (+ self.costFromStartP self.costToEndP))
    (when (> self.totalCostP self.pathFindingNodeCostInfoData.MAX_NODE_COST)
      (raise (Exception "Max Cost Exceeded")))
    None)
  (defn setCostFromStart [self cost]
    (setv self.costFromStartP cost)
    None)
  (defn addCostFromStart [self cost]
    (+= self.costFromStartP cost)
    None)
  (defn compareTo [self pathFindingNodeCostInfo]
    (cond
      (< self.totalCostP pathFindingNodeCostInfo.totalCostP)
        (return (- 1))
      (> self.totalCostP pathFindingNodeCostInfo.totalCostP)
        (return 1))
    (return 0))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))))
    (stringBuffer.append (. (CommonLabels.getInstance) COLON_SEP))
    (stringBuffer.append "CostFromStart: ")
    (stringBuffer.appendlong self.costFromStartP)
    (stringBuffer.append " CostToEnd: ")
    (stringBuffer.appendlong self.costToEndP)
    (stringBuffer.append " TotalCost: ")
    (stringBuffer.appendlong self.totalCostP)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
(import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoData [PathFindingNodeCostInfoData])

