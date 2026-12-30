; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBaseInterface [PathFindingNodeCostInfoFactoryBaseInterface])
(defclass PathFindingNodeCostInfoFactoryBase [PathFindingNodeCostInfoFactoryBaseInterface]
  (setv #^ PathFindingNodeCostInfoFactoryBase NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE None)
  (defn create [self #^ BasicGeographicMap geographicMapInterface #^ GeographicMapCellPosition comingFromGeographicMapCellPosition #^ GeographicMapCellPosition geographicMapCellPosition #^ long costFromStart #^ long costToEnd]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getTotalCost [self #^ BasicGeographicMap geographicMapInterface #^ GeographicMapCellPosition comingFromGeographicMapCellPosition #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError))))

; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
(defn _PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE []
  (return (PathFindingNodeCostInfoFactoryBase)))

(lazy_static PathFindingNodeCostInfoFactoryBase "NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE" _PathFindingNodeCostInfoFactoryBase_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE)

