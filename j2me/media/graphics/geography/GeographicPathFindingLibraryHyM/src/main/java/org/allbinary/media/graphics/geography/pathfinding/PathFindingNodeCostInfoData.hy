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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PathFindingNodeCostInfoData []
  (setv #^ PathFindingNodeCostInfoData instance None)
  (defn _init_fields [self]
    (setv self.MAX_TOTAL_COST 2147483647)
    (setv self.MAX_NODE_COST (java_divide 2147483647 10000))
    None)
  (defn [staticmethod] getInstance []
    (return PathFindingNodeCostInfoData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _PathFindingNodeCostInfoData_instance []
  (return (PathFindingNodeCostInfoData)))

(lazy_static PathFindingNodeCostInfoData "instance" _PathFindingNodeCostInfoData_instance)

