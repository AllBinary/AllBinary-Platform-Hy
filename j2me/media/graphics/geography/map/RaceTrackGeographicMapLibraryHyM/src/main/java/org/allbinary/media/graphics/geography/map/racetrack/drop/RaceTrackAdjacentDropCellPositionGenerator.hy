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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackDropCellPositionGenerator [RaceTrackDropCellPositionGenerator])
(defclass [java_inherited_overloads] RaceTrackAdjacentDropCellPositionGenerator [RaceTrackDropCellPositionGenerator]
  (setv #^ RaceTrackAdjacentDropCellPositionGenerator SINGLETON None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "layerCoveringCellPositionsUtil" None))
    (. (vars self) (setdefault "groupCommonFactory" None))
    (. (vars self) (setdefault "surroundingCellPositions" None))
    (. (vars self) (setdefault "hashtable" None))
    (. (vars self) (setdefault "geographicMapDirectionUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.identification.GroupCommonFactory [GroupCommonFactory])
    (import org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil [LayerCoveringCellPositionsUtil])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil [GeographicMapDirectionUtil])
    (setv self.layerCoveringCellPositionsUtil (LayerCoveringCellPositionsUtil.getInstance))
    (setv self.groupCommonFactory (GroupCommonFactory.getInstance))
    (setv self.surroundingCellPositions (* [None] 4))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv self.geographicMapDirectionUtil (GeographicMapDirectionUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionGeneratorInterface [DropCellPositionGeneratorInterface])
    (return RaceTrackAdjacentDropCellPositionGenerator.SINGLETON))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn getFirstNonRoadAdjacentCellPosition [self #^ int column #^ int row]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap [BaseRaceTrackGeographicMap])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType [RaceTrackGeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory])
    (setv nonRoadGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv geographicMapCellPositionFactory (self.raceTrackGeographicMap.getGeographicMapCellPositionFactory))
    (self.surroundingCellPositions.__setitem__ 0 (geographicMapCellPositionFactory.getAt column (if (and (<= (setx _jw (- row 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (self.surroundingCellPositions.__setitem__ 1 (geographicMapCellPositionFactory.getAt column (if (and (<= (setx _jw (+ row 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (self.surroundingCellPositions.__setitem__ 2 (geographicMapCellPositionFactory.getAt (if (and (<= (setx _jw (- column 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) row))
    (self.surroundingCellPositions.__setitem__ 3 (geographicMapCellPositionFactory.getAt (if (and (<= (setx _jw (+ column 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) row))
    (setv baseRaceTrackGeographicMap self.raceTrackGeographicMap)
    (setv raceTrackGeographicMapCellTypeFactory (baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory))
    (setv geographicMapCellPosition None)
    (setv raceTrackGeographicMapCellType None)
    (setv index (len self.surroundingCellPositions))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv geographicMapCellPosition (get self.surroundingCellPositions index))
      (setv raceTrackGeographicMapCellType (self.raceTrackGeographicMap.getCellTypeAt geographicMapCellPosition))
      (when (not (raceTrackGeographicMapCellTypeFactory.isPath raceTrackGeographicMapCellType))
        (setv nonRoadGeographicMapCellPosition geographicMapCellPosition)
        (break)))
    (return nonRoadGeographicMapCellPosition))
  (defn update [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager #^ BasicGeographicMap geographicMapInterface]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (self.hashtable.put AllBinaryGameLayerManager.ID allBinaryGameLayerManager)
    (java_super_call (super) "update" allBinaryGameLayerManager geographicMapInterface)
    None)
  (defn drop [self #^ AllBinaryLayerManager allBinaryLayerManager #^ int index]
    (import org.allbinary.media.graphics.geography.map.racetrack.drop.RaceTrackAdjacentDropLayerFactory [RaceTrackAdjacentDropLayerFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.game.identification.BasicGroupFactory [BasicGroupFactory])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory [DropCellPositionHistory])
    (import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap [BaseRaceTrackGeographicMap])
    (setv geographicMapCellPosition (self.list_.get index))
    (setv randomGeographicMapCellPosition (self.getFirstNonRoadAdjacentCellPosition (geographicMapCellPosition.getColumn) (geographicMapCellPosition.getRow)))
    (when (is randomGeographicMapCellPosition None)
      (return))
    (setv dropCellPositionHistory (DropCellPositionHistory.getInstance))
    (when (not (dropCellPositionHistory.isCellPositionWithDrop geographicMapCellPosition))
      (setv direction (self.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition randomGeographicMapCellPosition geographicMapCellPosition))
      (setv objectCanBeNull (self.hashtable.get self.groupCommonFactory.ID))
      (if (is-not objectCanBeNull None)
        None
        (self.hashtable.put self.groupCommonFactory.ID (. (BasicGroupFactory.getInstance) NONE_ARRAY)))
      (self.hashtable.put (. (DirectionFactory.getInstance) NAME) direction)
      (setv point (randomGeographicMapCellPosition.getPoint))
      (setv x (point.getX))
      (setv y (point.getY))
      (setv z (point.getZ))
      (setv layerInterface (. (RaceTrackAdjacentDropLayerFactory.getInstance) (getRandomInstance) (getNextInstance self.hashtable x y z)))
      (setv baseRaceTrackGeographicMap self.raceTrackGeographicMap)
      (setv list_ (self.layerCoveringCellPositionsUtil.getAll baseRaceTrackGeographicMap randomGeographicMapCellPosition layerInterface (BasicArrayListD)))
      (when (dropCellPositionHistory.anyCellPositionWithDrop list_)
        (return))
      (setv geographicMapCellType None)
      (setv index2 (list_.size))
      (while (>= (setx index2 (if (> index2 (- 1073741823)) (- index2 1) (if (!= index2 (- 2147483648)) (- index2 1) 2147483647))) 0)
        (setv geographicMapCellType (self.raceTrackGeographicMap.getCellTypeAt (list_.get index2)))
        (when (self.raceTrackGeographicMapCellTypeFactory.isPath geographicMapCellType)
          (return)))
      (dropCellPositionHistory.addAll list_ layerInterface)
      (allBinaryLayerManager.append layerInterface))
    None))

; from org.allbinary.game.identification.GroupCommonFactory import GroupCommonFactory
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.game.identification.BasicGroupFactory import BasicGroupFactory
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.geographic.map.LayerCoveringCellPositionsUtil import LayerCoveringCellPositionsUtil
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil import GeographicMapDirectionUtil
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionGeneratorInterface import DropCellPositionGeneratorInterface
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory import DropCellPositionHistory
; from org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap import BaseRaceTrackGeographicMap
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellType import RaceTrackGeographicMapCellType
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory import RaceTrackGeographicMapCellTypeFactory
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _RaceTrackAdjacentDropCellPositionGenerator_SINGLETON []
  (return (RaceTrackAdjacentDropCellPositionGenerator)))

(lazy_static RaceTrackAdjacentDropCellPositionGenerator "SINGLETON" _RaceTrackAdjacentDropCellPositionGenerator_SINGLETON)

