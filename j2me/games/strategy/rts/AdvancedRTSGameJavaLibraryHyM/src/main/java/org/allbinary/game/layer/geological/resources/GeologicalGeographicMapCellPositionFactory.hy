; 
; AllBinary Open License Version 1 
; Copyright (c) 2002 AllBinary 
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
(import org.allbinary.media.graphics.geography.map.GeographicMapCellPositionFactoryInterface [GeographicMapCellPositionFactoryInterface])
(defclass GeologicalGeographicMapCellPositionFactory [GeographicMapCellPositionFactoryInterface]
  (defn _init_fields [self]
    (when (not-in "resourcePerMapCellType" (vars self))
      (setv self.resourcePerMapCellType None))
    None)
  (defn __init__ [self resourcePerMapCellType]
    (__class__._init_fields self)
    (setv self.resourcePerMapCellType resourcePerMapCellType)
    None)
  (defn getInstance [self geographicMapInterface i_column i_row columns rows width height]
    (import org.allbinary.game.layer.geological.resources.GeologicalGeographicMapCellPosition [GeologicalGeographicMapCellPosition])
    (import org.allbinary.game.layer.geological.resources.GeologicalResource [GeologicalResource])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv resources (+ (get self.resourcePerMapCellType (tiledLayer.getCell i_column i_row)) (. (MyRandomFactory.getInstance) (getAbsoluteNextInt 1000))))
    (return (GeologicalGeographicMapCellPosition i_column i_row columns rows width height (GeologicalResource resources)))))

; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition

