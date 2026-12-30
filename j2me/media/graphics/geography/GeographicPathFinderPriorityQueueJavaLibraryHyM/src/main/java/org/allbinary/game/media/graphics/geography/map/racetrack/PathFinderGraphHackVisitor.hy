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
(import org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor [BasePathFinderGraphVisitor])
;1.4.2
(defclass [java_inherited_overloads] PathFinderGraphHackVisitor [BasePathFinderGraphVisitor]
  (defn __init__ [self #^ BasicGeographicMap geographicMapInterface #^ int edgeMinimum #^ int minPathWeight #^ int maxPathWeight]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (. (super) (__init__ geographicMapInterface edgeMinimum minPathWeight maxPathWeight))
    None)
  (defn visit [self #^ object graph #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.fixStart graph startPathFindingNodeList)
    (self.fixEnd graph endPathFindingNodeList)
    (self.fixOverPassEdges graph)
    None)
  (defn fixStart [self #^ object graph #^ BasicArrayList startPathFindingNodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn fixEnd [self #^ object graph #^ BasicArrayList endPathFindingNodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn fixOverPassEdges [self #^ object graph]
    None)
  (defn fixPath [self #^ BasicArrayList startPathFindingNodeList #^ BasicArrayList endPathFindingNodeList #^ BasicArrayList pathList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn removeOverPassEdges [self #^ BasicArrayList pathList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn isValid [self #^ object graphPath]
    (return False)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap

