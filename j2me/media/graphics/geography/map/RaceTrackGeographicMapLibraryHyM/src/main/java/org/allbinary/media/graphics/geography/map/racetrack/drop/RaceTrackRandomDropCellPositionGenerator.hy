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
; package org.allbinary.media.graphics.geography.map.racetrack.drop
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator [RaceTrackDropCellPositionGenerator])
(defclass [java_inherited_overloads] RaceTrackRandomDropCellPositionGenerator [RaceTrackDropCellPositionGenerator]
  (setv #^ RaceTrackRandomDropCellPositionGenerator SINGLETON None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "myRandomFactory" None))
    (. (vars self) (setdefault "cellsPerRowOrColumn" 0))
    (. (vars self) (setdefault "totalCells" 0))
    (. (vars self) (setdefault "rowArray" None))
    (. (vars self) (setdefault "columnArray" None))
    (. (vars self) (setdefault "cellWidth" 0))
    (. (vars self) (setdefault "cellHeight" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (setv self.myRandomFactory (MyRandomFactory.getInstance))
    (setv self.cellsPerRowOrColumn 3)
    (setv self.totalCells (- (& (+ (* self.cellsPerRowOrColumn self.cellsPerRowOrColumn) 0x80000000) 0xffffffff) 0x80000000))
    (setv self.rowArray [0 1 2 0 1 2 0 1 2])
    (setv self.columnArray [0 0 0 1 1 1 2 2 2])
    (when (not-in "cellWidth" (vars self))
      (setv self.cellWidth 0))
    (when (not-in "cellHeight" (vars self))
      (setv self.cellHeight 0))
    None)
  (defn [staticmethod] getInstance []
    (return RaceTrackRandomDropCellPositionGenerator.SINGLETON))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn update [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager #^ BasicGeographicMap geographicMapInterface]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (java_super_call (super) "update" allBinaryGameLayerManager geographicMapInterface)
    (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv self.cellWidth (java_divide (tiledLayer.getCellWidth) self.cellsPerRowOrColumn))
    (setv self.cellHeight (java_divide (tiledLayer.getCellHeight) self.cellsPerRowOrColumn))
    None)
  (defn drop [self #^ AllBinaryLayerManager allBinaryLayerManager #^ int index]
    (import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.game.layer.drop.DropLayerFactory [DropLayerFactory])
    (import org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool [PickupLayerCircularStaticPool])
    (import org.allbinary.game.layer.pickup.RaceTrackPickupLayer [RaceTrackPickupLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv geographicMapCellPosition (self.list_.get index))
    (setv point (geographicMapCellPosition.getPoint))
    (setv randomCell (self.myRandomFactory.getAbsoluteNextInt self.totalCells))
    (setv row (get self.rowArray randomCell))
    (setv column (get self.columnArray randomCell))
    (setv x (+ (point.getX) (if (and (<= (setx _jw (* row self.cellWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv y (+ (point.getY) (if (and (<= (setx _jw (* column self.cellHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv pickedUpLayerInterfaceFactory (. (DropLayerFactory.getInstance) (getRandomInstance)))
    (setv tiledLayer (self.raceTrackGeographicMap.getAllBinaryTiledLayer))
    (setv pickupLayer (. (PickupLayerCircularStaticPool.getInstance) (getInstanceXYZ pickedUpLayerInterfaceFactory x y (+ (tiledLayer.getZP) 3))))
    (pickupLayer.setTiledLayer tiledLayer)
    (allBinaryLayerManager.append pickupLayer)
    None))

; from org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface import PickedUpLayerInterfaceFactoryInterface
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.layer.drop.DropLayerFactory import DropLayerFactory
; from org.allbinary.game.layer.pickup.PickupLayerCircularStaticPool import PickupLayerCircularStaticPool
; from org.allbinary.game.layer.pickup.RaceTrackPickupLayer import RaceTrackPickupLayer
; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
(defn _RaceTrackRandomDropCellPositionGenerator_SINGLETON []
  (return (RaceTrackRandomDropCellPositionGenerator)))

(lazy_static RaceTrackRandomDropCellPositionGenerator "SINGLETON" _RaceTrackRandomDropCellPositionGenerator_SINGLETON)

