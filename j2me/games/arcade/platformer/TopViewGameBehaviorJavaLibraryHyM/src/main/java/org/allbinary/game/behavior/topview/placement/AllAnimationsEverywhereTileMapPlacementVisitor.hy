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
; package org.allbinary.game.behavior.topview.placement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.behavior.topview.placement.TileMapPlacementVisitor [TileMapPlacementVisitor])
(defclass [java_inherited_overloads] AllAnimationsEverywhereTileMapPlacementVisitor [TileMapPlacementVisitor]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn visit [self lastMap mapData]
    (import org.mapeditor.core.TiledMap [TiledMap])
    (setv size (len mapData))
    (setv size2 (- (len (get mapData 0)) 7))
    (for [index (range 0 size)]
      (for [index2 (range 0 size2 7)]
        (setv (get (get mapData index) index2) 1)
        (setv (get (get mapData index) (+ index2 1)) 17)
        (setv (get (get mapData index) (+ index2 2)) 33)
        (setv (get (get mapData index) (+ index2 3)) 49)
        (setv (get (get mapData index) (+ index2 4)) 65)
        (setv (get (get mapData index) (+ index2 5)) 81)
        (setv (get (get mapData index) (+ index2 6)) 97)))
    None))

; from org.mapeditor.core.TiledMap import TiledMap

