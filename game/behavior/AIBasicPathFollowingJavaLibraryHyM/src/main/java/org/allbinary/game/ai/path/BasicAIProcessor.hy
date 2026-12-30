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
; package org.allbinary.game.ai.path
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass BasicAIProcessor []
  (defn _init_fields [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil [GeographicMapDirectionUtil])
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "geographicMapCellHistory" (vars self))
      (setv self.geographicMapCellHistory None))
    (when (not-in "geographicMapCellPositionBasicArrayList" (vars self))
      (setv self.geographicMapCellPositionBasicArrayList None))
    (when (not-in "geographicMapCellPathHistoryInfo" (vars self))
      (setv self.geographicMapCellPathHistoryInfo None))
    (when (not-in "basicAI" (vars self))
      (setv self.basicAI None))
    (setv self.geographicMapDirectionUtil (GeographicMapDirectionUtil.getInstance))
    None)
  (defn __init__ [self #^ str name #^ GeographicMapCellHistory geographicMapCellHistory #^ GeographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo #^ BasicArrayList chosenPathList #^ AngleInfo angleInfo #^ int seed]
    (import org.allbinary.game.ai.path.BasicDirectionAIHelper [BasicDirectionAIHelper])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo [GeographicMapCellPathHistoryInfo])
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.geographicMapCellHistory geographicMapCellHistory)
    (setv self.geographicMapCellPositionBasicArrayList chosenPathList)
    (setv self.geographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo)
    (self.setName name)
    (self.setNewPath geographicMapCellHistory chosenPathList)
    (setv self.basicAI (BasicDirectionAIHelper (self.getName) angleInfo))
    None)
  (defn setNewPath [self #^ GeographicMapCellHistory geographicMapCellHistory #^ BasicArrayList chosenPathList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (self.setGeographicMapCellHistory geographicMapCellHistory)
    (setv self.geographicMapCellPositionBasicArrayList chosenPathList)
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo [GeographicMapCellPathHistoryInfo])
    (setv self.geographicMapCellPathHistoryInfo (GeographicMapCellPathHistoryInfo))
    (self.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition (self.geographicMapCellPositionBasicArrayList.get (if (and (<= (setx _jw (- (self.geographicMapCellPositionBasicArrayList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (self.geographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition (self.geographicMapCellPositionBasicArrayList.get (if (and (<= (setx _jw (- (self.geographicMapCellPositionBasicArrayList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (self.update)
    None)
  (defn goTowardNextChosenOnPathPosition [self #^ GeographicMapCellPosition currentGeographicMapCellPosition]
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv keyDirection (- 1))
    (setv goToGeographicMapCellPosition (self.geographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition))
    (setv geographicMapDirectionData (self.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition currentGeographicMapCellPosition goToGeographicMapCellPosition))
    (when (is geographicMapDirectionData (. (DirectionFactory.getInstance) NOT_BORDERED_WITH))
      (setv geographicMapDirectionData (self.geographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition currentGeographicMapCellPosition goToGeographicMapCellPosition)))
    (setv keyDirection (self.basicAI.getAIKeyPressedFromDirection geographicMapDirectionData))
    (return keyDirection))
  (defn update [self]
    (self.geographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition (. (self.getGeographicMapCellHistory) (getFirstUnvisited)))
    (self.geographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition (self.geographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition))
    None)
  (defn processAI [self #^ AllBinaryLayerManager myManager #^ GeographicMapCellPosition currentGeographicMapCellPosition]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv keyDirection (- 1))
    (if (self.geographicMapCellPositionBasicArrayList.contains currentGeographicMapCellPosition)
      (do
        (self.update)
        (setv keyDirection (self.goTowardNextChosenOnPathPosition currentGeographicMapCellPosition))
        (self.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition currentGeographicMapCellPosition))
      (setv keyDirection (self.goTowardNextChosenOnPathPosition currentGeographicMapCellPosition)))
    (return keyDirection))
  (defn getName [self]
    (return self.name))
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn getGeographicMapCellPathHistoryInfo [self]
    (import org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo [GeographicMapCellPathHistoryInfo])
    (return self.geographicMapCellPathHistoryInfo))
  (defn setGeographicMapCellPathHistoryInfo [self #^ GeographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo]
    (import org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo [GeographicMapCellPathHistoryInfo])
    (setv self.geographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo)
    None)
  (defn getGeographicMapCellHistory [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (return self.geographicMapCellHistory))
  (defn setGeographicMapCellHistory [self #^ GeographicMapCellHistory geographicMapCellHistory]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (setv self.geographicMapCellHistory geographicMapCellHistory)
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil import GeographicMapDirectionUtil
; from org.allbinary.media.graphics.geography.pathfinding.GeographicMapCellPathHistoryInfo import GeographicMapCellPathHistoryInfo

