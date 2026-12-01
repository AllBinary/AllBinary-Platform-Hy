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
; Java interface
(import __future__ [annotations])
(defclass TopViewCharacterInterface []
  (defn terrainMove [self geographicMapInterfaceArray geographicMapCellTypeArray x y]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (raise (NotImplementedError)))
  (defn terrainEvent [self x y geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (raise (NotImplementedError)))
  (defn move [self]
    (raise (NotImplementedError)))
  (defn upp [self]
    (raise (NotImplementedError)))
  (defn leftp [self]
    (raise (NotImplementedError)))
  (defn rightp [self]
    (raise (NotImplementedError)))
  (defn reset [self]
    (raise (NotImplementedError))))

; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType

