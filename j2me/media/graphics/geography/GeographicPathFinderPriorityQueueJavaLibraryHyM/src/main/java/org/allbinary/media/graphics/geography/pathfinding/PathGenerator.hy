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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.pathfinding.PathGeneratorInterface [PathGeneratorInterface])
(defclass PathGenerator [PathGeneratorInterface]
  (setv #^ PathGenerator SINGLETON None)
  (defn [staticmethod] getInstance []
    (return PathGenerator.SINGLETON))
  (defn __init__ [self]
    None)
  (defn init [self #^ object geographicMapInterface #^ int totalPaths]
    None)
  (defn getInstanceNoCache [self #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ int totalPaths]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv geographicMapCellPositionBasicArrayList (self.create geographicMapInterface pathFindingInfo totalPaths))
    (return geographicMapCellPositionBasicArrayList))
  (defn createList [self #^ BasicGeographicMap geographicMapInterface #^ GeographicMapCellHistory geographicMapCellHistory #^ PathFindingInfo pathFindingInfo #^ int totalPaths]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn create [self #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ int totalPaths]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv startPathFindingNodeList (pathFindingInfo.getStartPathFindingNodeList))
    (setv endPathFindingNodeList (pathFindingInfo.getEndPathFindingNodeList))
    (setv geographicPathFinderInterface (pathFindingInfo.getPathFinder))
    (setv geographicMapCellPositionBasicArrayList (geographicPathFinderInterface.searchTotalPath startPathFindingNodeList endPathFindingNodeList totalPaths))
    (return geographicMapCellPositionBasicArrayList))
  (defn createN [self #^ BasicGeographicMap geographicMapInterface #^ PathFindingInfo pathFindingInfo #^ int totalPaths #^ MultipassState multipassState]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv startPathFindingNodeList (pathFindingInfo.getStartPathFindingNodeList))
    (setv endPathFindingNodeList (pathFindingInfo.getEndPathFindingNodeList))
    (setv geographicPathFinderInterface (pathFindingInfo.getPathFinder))
    (setv geographicMapCellPositionBasicArrayList (geographicPathFinderInterface.searchTotalPathN startPathFindingNodeList endPathFindingNodeList totalPaths multipassState))
    (return geographicMapCellPositionBasicArrayList))
  (defn isValid [self #^ BasicArrayList pathList #^ GeographicMapCellHistory geographicMapCellHistory]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError))))

; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _PathGenerator_SINGLETON []
  (return (PathGenerator)))

(lazy_static PathGenerator "SINGLETON" _PathGenerator_SINGLETON)

