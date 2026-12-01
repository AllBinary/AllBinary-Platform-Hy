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
(import org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface [PathGeneratorInterface])
(defclass PathGenerator [PathGeneratorInterface]
  (setv #^ PathGenerator SINGLETON None)
  (defn [staticmethod] getInstance []
    (return PathGenerator.SINGLETON))
  (defn __init__ [self]
    None)
  (defn init [self geographicMapInterface totalPaths]
    None)
  (defn getInstanceNoCache [self geographicMapInterface pathFindingInfo totalPaths]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv geographicMapCellPositionBasicArrayList (self.create geographicMapInterface pathFindingInfo totalPaths))
    (return geographicMapCellPositionBasicArrayList))
  (defn createList [self geographicMapInterface geographicMapCellHistory pathFindingInfo totalPaths]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn create [self geographicMapInterface pathFindingInfo totalPaths]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv startPathFindingNodeList (pathFindingInfo.getStartPathFindingNodeList))
    (setv endPathFindingNodeList (pathFindingInfo.getEndPathFindingNodeList))
    (setv geographicPathFinderInterface (pathFindingInfo.getPathFinder))
    (setv geographicMapCellPositionBasicArrayList (geographicPathFinderInterface.searchTotalPath startPathFindingNodeList endPathFindingNodeList totalPaths))
    (return geographicMapCellPositionBasicArrayList))
  (defn createN [self geographicMapInterface pathFindingInfo totalPaths multipassState]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv startPathFindingNodeList (pathFindingInfo.getStartPathFindingNodeList))
    (setv endPathFindingNodeList (pathFindingInfo.getEndPathFindingNodeList))
    (setv geographicPathFinderInterface (pathFindingInfo.getPathFinder))
    (setv geographicMapCellPositionBasicArrayList (geographicPathFinderInterface.searchTotalPathN startPathFindingNodeList endPathFindingNodeList totalPaths multipassState))
    (return geographicMapCellPositionBasicArrayList))
  (defn isValid [self pathList geographicMapCellHistory]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError))))

; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _PathGenerator_SINGLETON []
  (return (PathGenerator)))

(lazy_static PathGenerator "SINGLETON" _PathGenerator_SINGLETON)

