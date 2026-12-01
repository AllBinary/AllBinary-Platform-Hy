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
; package org.allbinary.game.behavior.topview
(import __future__ [annotations])
(defclass TopViewCharacterBehavior []
  (defn terrainEvent [self layer direction x y geographicMapInterfaceArray geographicMapCellPosition]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn terrainMove [self layer geographicMapInterfaceArray x y]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    None)
  (defn hasSolidBlock [self geographicMapInterfaceArray geographicMapCellTypeArray]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory [BasicTopViewGeographicMapCellTypeFactory])
    (setv size (len geographicMapInterfaceArray))
    (setv basicTopViewGeographicMapCellTypeFactory None)
    (for [index (range 0 size)]
      (setv basicTopViewGeographicMapCellTypeFactory (. (get geographicMapInterfaceArray index) (getGeographicMapCellTypeFactory)))
      (when (basicTopViewGeographicMapCellTypeFactory.BLOCK_CELL_TYPE.isType (get geographicMapCellTypeArray index))
        (return True)))
    (return False)))

; from org.allbinary.direction.Direction import Direction
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory import BasicTopViewGeographicMapCellTypeFactory

