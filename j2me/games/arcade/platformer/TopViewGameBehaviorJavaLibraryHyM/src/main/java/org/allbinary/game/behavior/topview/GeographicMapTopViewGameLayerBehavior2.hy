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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.behavior.topview.GeographicMapTopViewLayerBehavior [GeographicMapTopViewLayerBehavior])
(defclass [java_inherited_overloads] GeographicMapTopViewGameLayerBehavior2 [GeographicMapTopViewLayerBehavior]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "gravityUtil" None))
    (. (vars self) (setdefault "geographicMapBehavior" None))
    (. (vars self) (setdefault "autoStepBlocks" False))
    (. (vars self) (setdefault "offsetY" 0))
    (. (vars self) (setdefault "previousGeographicMapCellPosition" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior [MultiGeographicMapBehavior])
    (import org.allbinary.game.physics.acceleration.GravityUtil [GravityUtil])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv self.gravityUtil (GravityUtil.getInstance))
    (setv self.geographicMapBehavior (MultiGeographicMapBehavior))
    (when (not-in "autoStepBlocks" (vars self))
      (setv self.autoStepBlocks False))
    (when (not-in "offsetY" (vars self))
      (setv self.offsetY 0))
    (setv self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    None)
  (defn __init__ [self #^ int maxGravityActionIndex #^ bool autoStepBlocks #^ int offsetY]
    (__class__._java_defaults self)
    (. (super) (__init__ maxGravityActionIndex))
    (__class__._init_fields self)
    (setv self.autoStepBlocks autoStepBlocks)
    (setv self.offsetY offsetY)
    None)
  (defn gravity [self #^ VelocityProperties velocityProperties #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ (get list GeographicMapCellType) geographicMapCellTypeArray #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (when (is-not geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (self.geographicMapBehavior.getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition)
      (setv hasSolidBlock (self.hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (if (not hasSolidBlock)
        (do
          (self.gravityUtil.process velocityProperties self.gravityUtil.GAME_GRAVITY_VELOCITY)
          (velocityProperties.limitXYToForwardAndReverseMaxVelocity)
          (self.gravity))
        None))
    None)
  (setv _declared_gravity gravity)
  (defn gravity [self #* args #** kwargs]
    (when (and (= (+ (len args) (len kwargs)) 4) (or kwargs (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "VelocityProperties")))) (or (is (get args 1) None) (isinstance (get args 1) list)) (or (is (get args 2) None) (isinstance (get args 2) list)) (or (is (get args 3) None) (any (gfor base (. (type (get args 3)) __mro__) (= base.__name__ "GeographicMapCellPosition")))))))
      (return (__class__._declared_gravity self #* args #** kwargs)))
    (return (. (super) (gravity #* args #** kwargs))))
  (defn getPositionTopLeft [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ AllBinaryLayer layer #^ int x #^ int y]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv xCellPosition (+ (layer.getXP) (if (and (<= (setx _jw (- x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv yCellPosition (+ (layer.getYP) (if (and (<= (setx _jw (- y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (return (. (get geographicMapInterfaceArray 0) (getCellPositionAtXYNoThrow xCellPosition yCellPosition))))
  (defn getPositionTopRight [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ AllBinaryLayer layer #^ int x #^ int y]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv xCellPosition (+ (layer.getXP) (if (and (<= (setx _jw (- x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (layer.getWidth)))
    (setv yCellPosition (+ (layer.getYP) (if (and (<= (setx _jw (- y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (return (. (get geographicMapInterfaceArray 0) (getCellPositionAtXYNoThrow xCellPosition yCellPosition))))
  (defn getPositionBottomLeft [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ AllBinaryLayer layer #^ int x #^ int y]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv xCellPosition (+ (layer.getXP) (if (and (<= (setx _jw (- x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv yCellPosition (+ (layer.getYP) (if (and (<= (setx _jw (- y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (layer.getHeight)))
    (return (. (get geographicMapInterfaceArray 0) (getCellPositionAtXYNoThrow xCellPosition yCellPosition))))
  (defn getPositionBottomRight [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ AllBinaryLayer layer #^ int x #^ int y]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv xCellPosition (+ (layer.getXP) (if (and (<= (setx _jw (- x)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (layer.getWidth)))
    (setv yCellPosition (+ (layer.getYP) (if (and (<= (setx _jw (- y)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (layer.getHeight)))
    (return (. (get geographicMapInterfaceArray 0) (getCellPositionAtXYNoThrow xCellPosition yCellPosition))))
  (defn getLeftPosition [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ AllBinaryLayer layer]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv xCellPosition (layer.getXP))
    (setv yCellPosition (+ (layer.getYP) (layer.getHeight)))
    (return (. (get geographicMapInterfaceArray 0) (getCellPositionAtXYNoThrow xCellPosition yCellPosition))))
  (defn getRightPosition [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ AllBinaryLayer layer]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv xCellPosition (+ (layer.getXP) (layer.getWidth)))
    (setv yCellPosition (+ (layer.getYP) (layer.getHeight)))
    (return (. (get geographicMapInterfaceArray 0) (getCellPositionAtXYNoThrow xCellPosition yCellPosition))))
  (defn getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ (get list GeographicMapCellType) geographicMapCellTypeArray #^ VelocityProperties velocityProperties #^ AllBinaryLayer layer #^ int x #^ int y]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv topLeftGeographicMapCellPosition (self.getPositionTopLeft geographicMapInterfaceArray layer x y))
    (setv geographicMapCellPosition (self.getGeographicMapCellPositionIfNotSolidBlockOrOffMap geographicMapInterfaceArray geographicMapCellTypeArray topLeftGeographicMapCellPosition velocityProperties layer))
    (when (is geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setv topRightGeographicMapCellPosition (self.getPositionTopRight geographicMapInterfaceArray layer x y))
    (setv geographicMapCellPosition (self.getGeographicMapCellPositionIfNotSolidBlockOrOffMap geographicMapInterfaceArray geographicMapCellTypeArray topRightGeographicMapCellPosition velocityProperties layer))
    (when (is geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setv bottomLeftGeographicMapCellPosition (self.getPositionBottomLeft geographicMapInterfaceArray layer x y))
    (setv geographicMapCellPosition (self.getGeographicMapCellPositionIfNotSolidBlockOrOffMap geographicMapInterfaceArray geographicMapCellTypeArray bottomLeftGeographicMapCellPosition velocityProperties layer))
    (when (is geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setv bottomRightGeographicMapCellPosition (self.getPositionBottomRight geographicMapInterfaceArray layer x y))
    (setv geographicMapCellPosition (self.getGeographicMapCellPositionIfNotSolidBlockOrOffMap geographicMapInterfaceArray geographicMapCellTypeArray bottomRightGeographicMapCellPosition velocityProperties layer))
    (if (is geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      None
      None)
    (return geographicMapCellPosition))
  (defn getGeographicMapCellPositionIfNotSolidBlockOrOffMap [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ (get list GeographicMapCellType) geographicMapCellTypeArray #^ GeographicMapCellPosition geographicMapCellPosition #^ VelocityProperties velocityProperties #^ AllBinaryLayer layer]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (if (is-not geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (do
        (setv possibleStepGeographicMapCellPosition geographicMapCellPosition)
        (setv tiledLayer (. (get geographicMapInterfaceArray 0) (getAllBinaryTiledLayer)))
        (when (and (> (possibleStepGeographicMapCellPosition.getColumn) 0) (> (possibleStepGeographicMapCellPosition.getRow) 0) (< (possibleStepGeographicMapCellPosition.getColumn) (tiledLayer.getColumns)) (< (possibleStepGeographicMapCellPosition.getRow) (tiledLayer.getRows)))
          (self.geographicMapBehavior.getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
          (setv hasSolidBlock (self.hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
          (setv hasOffMap (self.isOffMap geographicMapInterfaceArray geographicMapCellTypeArray))
          (if (or hasSolidBlock hasOffMap)
            (do
              (setv self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
              (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (do
              (setv self.previousGeographicMapCellPosition possibleStepGeographicMapCellPosition)
              (return possibleStepGeographicMapCellPosition)))))
      None)
    (setv self.previousGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
  (defn moveAndLand [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ (get list GeographicMapCellType) geographicMapCellTypeArray #^ GeographicMapCellPosition geographicMapCellPosition #^ VelocityProperties velocityProperties #^ AllBinaryLayer layer #^ int x #^ int y]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (if (is-not geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (do
        (setv topViewCharacterInterface layer)
        (topViewCharacterInterface.terrainMove geographicMapInterfaceArray geographicMapCellTypeArray x y))
      None)
    None)
  (defn move [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ (get list GeographicMapCellType) geographicMapCellTypeArray #^ VelocityProperties velocityProperties #^ AllBinaryLayer layer #^ int x #^ int y]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv geographicMapCellPosition (self.getGeographicMapCellPositionIfNotSolidBlockOrOffMapLocation geographicMapInterfaceArray geographicMapCellTypeArray velocityProperties layer x y))
    (self.moveAndLand geographicMapInterfaceArray geographicMapCellTypeArray geographicMapCellPosition velocityProperties layer x y)
    (if (is geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (return False)
      (return True))
    None)
  (defn left [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ (get list GeographicMapCellType) geographicMapCellTypeArray #^ VelocityProperties velocityProperties #^ AllBinaryLayer layer]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv geographicMapCellPosition (self.getLeftPosition geographicMapInterfaceArray layer))
    (when (is-not geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (setv possibleStepGeographicMapCellPosition (. (get geographicMapInterfaceArray 0) (getGeographicMapCellPositionFactory) (getAt (geographicMapCellPosition.getColumn) (- (geographicMapCellPosition.getRow) 1))))
      (self.geographicMapBehavior.getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
      (setv hasSolidBlock (self.hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (if hasSolidBlock
        (if self.autoStepBlocks
          (do
            (setv topViewCharacterInterface layer)
            (topViewCharacterInterface.leftp))
          (. (velocityProperties.getVelocityXBasicDecimalP) (setint 0)))
        (do
          (setv topViewCharacterInterface layer)
          (topViewCharacterInterface.leftp))))
    None)
  (defn right [self #^ (get list BasicGeographicMap) geographicMapInterfaceArray #^ (get list GeographicMapCellType) geographicMapCellTypeArray #^ VelocityProperties velocityProperties #^ AllBinaryLayer layer]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv geographicMapCellPosition (self.getRightPosition geographicMapInterfaceArray layer))
    (when (is-not geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (setv possibleStepGeographicMapCellPosition (. (get geographicMapInterfaceArray 0) (getGeographicMapCellPositionFactory) (getAt (geographicMapCellPosition.getColumn) (- (geographicMapCellPosition.getRow) 1))))
      (self.geographicMapBehavior.getCellTypeAt geographicMapInterfaceArray geographicMapCellTypeArray possibleStepGeographicMapCellPosition)
      (setv hasSolidBlock (self.hasSolidBlock geographicMapInterfaceArray geographicMapCellTypeArray))
      (if hasSolidBlock
        (if self.autoStepBlocks
          (do
            (setv topViewCharacterInterface layer)
            (topViewCharacterInterface.rightp))
          (. (velocityProperties.getVelocityXBasicDecimalP) (setint 0)))
        (do
          (setv topViewCharacterInterface layer)
          (topViewCharacterInterface.rightp))))
    None))

; from org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior import MultiGeographicMapBehavior
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.physics.acceleration.GravityUtil import GravityUtil
; from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory

