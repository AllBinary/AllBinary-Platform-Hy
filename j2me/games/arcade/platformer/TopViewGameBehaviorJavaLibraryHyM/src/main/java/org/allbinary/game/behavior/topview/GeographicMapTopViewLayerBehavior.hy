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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.behavior.topview.TopViewGameLayerBehavior [TopViewGameLayerBehavior])
(defclass [java_inherited_overloads] GeographicMapTopViewLayerBehavior [TopViewGameLayerBehavior]
  (defn __init__ [self maxGravityActionIndex]
    (. (super) (__init__ maxGravityActionIndex))
    None)
  (defn getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
  (defn getGeographicMapCellPositionIfNotSolidBlockOrOffMap [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
  (defn getGeographicMapCellPositionFromListIfNotSolidBlockOrOffMap [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPositionList velocityProperties layer]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
  (defn gravity [self velocityProperties geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    None)
  (defn left [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    None)
  (defn move [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (return False))
  (defn moveAndLand [self geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    None)
  (defn right [self geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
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
    (return False))
  (defn isOffMap [self geographicMapInterfaceArray geographicMapCellTypeArray]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory [BasicTopViewGeographicMapCellTypeFactory])
    (setv size (len geographicMapInterfaceArray))
    (setv basicTopViewGeographicMapCellTypeFactory None)
    (for [index (range 0 size)]
      (setv basicTopViewGeographicMapCellTypeFactory (. (get geographicMapInterfaceArray index) (getGeographicMapCellTypeFactory)))
      (when (basicTopViewGeographicMapCellTypeFactory.OFF_MAP_CELL_TYPE.isType (get geographicMapCellTypeArray index))
        (return True)))
    (return False)))

; from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.topview.BasicTopViewGeographicMapCellTypeFactory import BasicTopViewGeographicMapCellTypeFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList

