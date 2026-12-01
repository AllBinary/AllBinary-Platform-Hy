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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfoInterface [PathFindingInfoInterface])
(defclass PathFindingInfo [PathFindingInfoInterface]
  (setv #^ PathFindingInfo NULL_PATH_FINDING_INFO None)
  (defn _init_fields [self]
    (setv self.pathFinder GeographicPathFinderBase.NULL_GEOGRAPHIC_PATH_FINDER_BASE)
    (when (not-in "startPathFindingNodeList" (vars self))
      (setv self.startPathFindingNodeList None))
    (when (not-in "endPathFindingNodeList" (vars self))
      (setv self.endPathFindingNodeList None))
    (when (not-in "pathFindingNodeCostInfoFactoryInterface" (vars self))
      (setv self.pathFindingNodeCostInfoFactoryInterface None))
    None)
  (defn __init__ [self pathFindingNodeCostInfoFactoryInterface startPathFindingNodeList endPathFindingNodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (setv self.pathFindingNodeCostInfoFactoryInterface pathFindingNodeCostInfoFactoryInterface)
    (setv self.startPathFindingNodeList startPathFindingNodeList)
    (setv self.endPathFindingNodeList endPathFindingNodeList)
    None)
  (defn getStartPathFindingNodeList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.startPathFindingNodeList))
  (defn getEndPathFindingNodeList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.endPathFindingNodeList))
  (defn getPathFinder [self]
    (return self.pathFinder))
  (defn addStartPathFindingNode [self startPathFindingNode]
    (self.startPathFindingNodeList.add startPathFindingNode)
    None)
  (defn addEndPathFindingNode [self endPathFindingNode]
    (self.endPathFindingNodeList.add endPathFindingNode)
    None)
  (defn setPathFinder [self pathFinder]
    (setv self.pathFinder pathFinder)
    None)
  (defn getPathFindingNodeCostInfoFactoryInterface [self]
    (return self.pathFindingNodeCostInfoFactoryInterface)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(import org.allbinary.media.graphics.geography.pathfinding.GeographicPathFinderBase [GeographicPathFinderBase])
(defn _PathFindingInfo_NULL_PATH_FINDING_INFO []
  (import org.allbinary.media.graphics.geography.pathfinding.PathFindingNodeCostInfoFactoryBase [PathFindingNodeCostInfoFactoryBase])
  (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
  (return (PathFindingInfo PathFindingNodeCostInfoFactoryBase.NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE (. (BasicArrayListUtil.getInstance) (getImmutableInstance)) (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))))

(lazy_static PathFindingInfo "NULL_PATH_FINDING_INFO" _PathFindingInfo_NULL_PATH_FINDING_INFO)

