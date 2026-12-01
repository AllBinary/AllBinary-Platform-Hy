; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer.geological.resources
(import __future__ [annotations])
(import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInitVisitorInterface [GeographicMapCellPositionFactoryInitVisitorInterface])
(defclass GeologicalGeographicMapCellPositionFactoryInitVisitor [GeographicMapCellPositionFactoryInitVisitorInterface]
  (defn visit [self tiledLayer cellPosition]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv geologicalGeographicMapCellPosition cellPosition)
    (. (geologicalGeographicMapCellPosition.getGeologicalResource) (init))
    None))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition

