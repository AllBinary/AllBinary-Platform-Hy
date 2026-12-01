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
(import org.allbinary.game.media.graphics.geography.map.racetrack.BasePathFinderGraphVisitor [BasePathFinderGraphVisitor])
;1.4.2
(defclass [java_inherited_overloads] PathFinderGraphHackVisitor [BasePathFinderGraphVisitor]
  (defn __init__ [self geographicMapInterface edgeMinimum minPathWeight maxPathWeight]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (. (super) (__init__ geographicMapInterface edgeMinimum minPathWeight maxPathWeight))
    None)
  (defn visit [self graph startPathFindingNodeList endPathFindingNodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.fixStart graph startPathFindingNodeList)
    (self.fixEnd graph endPathFindingNodeList)
    (self.fixOverPassEdges graph)
    None)
  (defn fixStart [self graph startPathFindingNodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn fixEnd [self graph endPathFindingNodeList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn fixOverPassEdges [self graph]
    None)
  (defn fixPath [self startPathFindingNodeList endPathFindingNodeList pathList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn removeOverPassEdges [self pathList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn isValid [self graphPath]
    (return False)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap

