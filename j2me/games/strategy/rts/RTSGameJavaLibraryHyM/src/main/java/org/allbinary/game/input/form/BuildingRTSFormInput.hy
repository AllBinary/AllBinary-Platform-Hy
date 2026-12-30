; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.input.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
(defclass [java_inherited_overloads] BuildingRTSFormInput [RTSFormInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "isUnitProducer" False))
    (. (vars self) (setdefault "buildOnPathGameNotificationEvent" None))
    (. (vars self) (setdefault "spotTakenGameNotificationEvent" None))
    (. (vars self) (setdefault "selectBuildSpotGameNotificationEvent" None))
    (. (vars self) (setdefault "roadCollisionGameNotificationEvent" None))
    (. (vars self) (setdefault "noMoneyGameNotificationEvent" None))
    (. (vars self) (setdefault "buildingCollisionGameNotificationEvent" None))
    (. (vars self) (setdefault "structureToCloseCollisionGameNotificationEvent" None))
    (. (vars self) (setdefault "buildingGameNotificationEvent" None))
    (. (vars self) (setdefault "mapEdgeGameNotificationEvent" None))
    (. (vars self) (setdefault "dropCellPositionHistory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory [DropCellPositionHistory])
    (when (not-in "isUnitProducer" (vars self))
      (setv self.isUnitProducer False))
    (when (not-in "buildOnPathGameNotificationEvent" (vars self))
      (setv self.buildOnPathGameNotificationEvent None))
    (when (not-in "spotTakenGameNotificationEvent" (vars self))
      (setv self.spotTakenGameNotificationEvent None))
    (when (not-in "selectBuildSpotGameNotificationEvent" (vars self))
      (setv self.selectBuildSpotGameNotificationEvent None))
    (when (not-in "roadCollisionGameNotificationEvent" (vars self))
      (setv self.roadCollisionGameNotificationEvent None))
    (when (not-in "noMoneyGameNotificationEvent" (vars self))
      (setv self.noMoneyGameNotificationEvent None))
    (when (not-in "buildingCollisionGameNotificationEvent" (vars self))
      (setv self.buildingCollisionGameNotificationEvent None))
    (when (not-in "structureToCloseCollisionGameNotificationEvent" (vars self))
      (setv self.structureToCloseCollisionGameNotificationEvent None))
    (when (not-in "buildingGameNotificationEvent" (vars self))
      (setv self.buildingGameNotificationEvent None))
    (when (not-in "mapEdgeGameNotificationEvent" (vars self))
      (setv self.mapEdgeGameNotificationEvent None))
    (setv self.dropCellPositionHistory (DropCellPositionHistory.getInstance))
    None)
  (defn __init__ [self #^ (get list Group) groupInterface #^ bool isUnitProducer]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.RTSGameStrings [RTSGameStrings])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (. (super) (__init__ groupInterface))
    (__class__._init_fields self)
    (setv self.isUnitProducer isUnitProducer)
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv basicColorFactory (BasicColorFactory.getInstance))
    (setv self.buildOnPathGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) BUILD_ON_PATH) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.spotTakenGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) SPOT_TAKEN) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.selectBuildSpotGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) SELECT_BUILD_SPOT) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.roadCollisionGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) ROAD_COLLISION) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.noMoneyGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) NO_MONEY) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.buildingCollisionGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) BUILDING_COLLISION) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.structureToCloseCollisionGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) STRUCTURE_TO_CLOSE) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.buildingGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) BUILDING) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    (setv self.mapEdgeGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) MAP_EDGE) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.PINK (. (BooleanFactory.getInstance) FALSE)))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    (setv geographicMapCompositeInterface allBinaryGameLayerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (self.buildOnPathGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.spotTakenGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.selectBuildSpotGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.roadCollisionGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.noMoneyGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.buildingCollisionGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.structureToCloseCollisionGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.buildingGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.mapEdgeGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    None)
  (defn processGameSpecific [self #^ CollidableDestroyableDamageableLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ ABCustomItem item #^ int itemIndex]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (java_super_call (super) "process" layerManager)
    (self.buildFromMotionInput rtsPlayerLayerInterface layerManager item itemIndex)
    None)
  (defn isPositionBlocked [self]
    (return (self.dropCellPositionHistory.isCellPositionWithDrop (self.getSelectedGeographicCellPosition))))
  (defn isDemoLocked [self #^ ABCustomItem item]
    (import org.allbinary.game.layer.DemoLockedWithCostLayerInterfaceFactoryInterface [DemoLockedWithCostLayerInterfaceFactoryInterface])
    (import org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem [LayerInterfaceFactoryImageItem])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.system.security.licensing.LockedUtil [LockedUtil])
    (setv factoryItem item)
    (setv layerInterfaceFactoryInterface (factoryItem.getLayerInterfaceFactoryInterface))
    (if (and (java_predicate (LockedUtil.getInstance) "isLocked") (java_predicate layerInterfaceFactoryInterface "isDemoLocked"))
      (return True)
      (return False))
    None)
  (defn buildFromMotionInput [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ ABCustomItem item #^ int itemIndex]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil [LockedFeatureNotificationUtil])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory])
    (setv commonStrings (CommonStrings.getInstance))
    (self.logUtil.putF commonStrings.START self "buildFromMotionInput")
    (when (is layerManager None)
      (raise (RuntimeError)))
    (setv geographicMapCompositeInterface layerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (when (self.isDemoLocked item)
      (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
      (. (LockedFeatureNotificationUtil.getInstance) (fireWithColor (geographicMapInterface.getForegroundBasicColor)))
      (return))
    (setv geographicMapCellPosition (self.getSelectedGeographicCellPosition))
    (if (is-not geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
      (if (not (java_predicate self "isPositionBlocked"))
        (do
          (setv geographicMapCellType (geographicMapInterface.getCellTypeAt geographicMapCellPosition))
          (setv raceTrackGeographicMapCellTypeFactory (geographicMapInterface.getGeographicMapCellTypeFactory))
          (if (not (raceTrackGeographicMapCellTypeFactory.isPath geographicMapCellType))
            (do
              (if (is (get self.newUnconstructedRTSLayerInterfaceArray itemIndex) (CollidableDestroyableDamageableLayer.getNullInstance))
                (self.newUnconstructedRTSLayerInterfaceArray.__setitem__ itemIndex (self.getInstance layerManager item geographicMapCellPosition))
                (do
                  (setv positionedLayer (get self.newUnconstructedRTSLayerInterfaceArray itemIndex))
                  (setv cellPoint (geographicMapCellPosition.getPoint))
                  (positionedLayer.setPosition (cellPoint.getX) (cellPoint.getY) (cellPoint.getZ))
                  (positionedLayer.geographicMapCellPositionAreaBase.update geographicMapInterface)))
              (setv rtsLayer (get self.newUnconstructedRTSLayerInterfaceArray itemIndex))
              (self.attemptBuild rtsPlayerLayerInterface layerManager rtsLayer itemIndex))
            (do
              (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
              (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
                (. (GameNotificationEventHandler.getInstance) (fireEvent self.buildOnPathGameNotificationEvent))))))
        (do
          (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
          (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
            (. (GameNotificationEventHandler.getInstance) (fireEvent self.spotTakenGameNotificationEvent)))))
      (do
        (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.selectBuildSpotGameNotificationEvent)))))
    None)
  (defn attemptBuild [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ RTSLayer layerInterface #^ int itemIndex]
    (import org.allbinary.game.layer.GeographicMapCellPositionAreaBase [GeographicMapCellPositionAreaBase])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.capital.Capital [Capital])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory])
    (self.logUtil.putF (str (. (StringMaker) (append "Layer: ") (append (. (StringUtil.getInstance) (toString layerInterface))))) self "attemptBuild")
    (setv geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
    (setv occupyList (geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList))
    (when (not (self.isBuildAttemptValid rtsPlayerLayerInterface layerInterface))
      (return False))
    (setv geographicMapCellType None)
    (for [index (range (if (and (<= (setx _jw (- (occupyList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv geographicMapCompositeInterface layerManager)
      (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
      (setv geographicMapCellType (geographicMapInterface.getCellTypeAt (occupyList.get index)))
      (setv raceTrackGeographicMapCellTypeFactory (geographicMapInterface.getGeographicMapCellTypeFactory))
      (when (raceTrackGeographicMapCellTypeFactory.isPath geographicMapCellType)
        (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.roadCollisionGameNotificationEvent)))
        (return False)))
    (setv cost (layerInterface.getCost))
    (setv capital (rtsPlayerLayerInterface.getCapital))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Trying to Build: ")
    (stringBuffer.append (layerInterface.getName))
    (stringBuffer.append " for: $")
    (stringBuffer.appendint cost)
    (stringBuffer.append " with ")
    (stringBuffer.appendint (int (capital.getTotalMoney)))
    (self.logUtil.putF (str stringBuffer) self "attemptBuild")
    (if (<= cost (capital.getTotalMoney))
      (do
        (layerInterface.construct rtsPlayerLayerInterface)
        (self.newUnconstructedRTSLayerInterfaceArray.__setitem__ itemIndex (CollidableDestroyableDamageableLayer.getNullInstance))
        (capital.removeMoney cost)
        (self.add rtsPlayerLayerInterface layerManager layerInterface)
        (return True))
      (do
        (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.noMoneyGameNotificationEvent)))
        (return False)))
    None)
  (defn isBuildAttemptValid [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ RTSLayer layerInterface]
    (import org.allbinary.game.layer.GeographicMapCellPositionAreaBase [GeographicMapCellPositionAreaBase])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (setv geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
    (setv occupyList (geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList))
    (when (self.dropCellPositionHistory.anyCellPositionWithDrop occupyList)
      (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
      (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
        (. (GameNotificationEventHandler.getInstance) (fireEvent self.buildingCollisionGameNotificationEvent)))
      (return False))
    (if (and self.isUnitProducer (self.dropCellPositionHistory.anyCellPositionWithDrop (geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList)))
      (do
        (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.structureToCloseCollisionGameNotificationEvent)))
        (return False))
      (when (self.isSurroundingCellsOffMap layerInterface)
        (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.mapEdgeGameNotificationEvent)))
        (return False)))
    (return True))
  (defn add [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ RTSLayer layerInterface]
    (import org.allbinary.game.input.RTSPlayerGameInput [RTSPlayerGameInput])
    (import org.allbinary.game.layer.GeographicMapCellPositionAreaBase [GeographicMapCellPositionAreaBase])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.media.audio.BuildingSound [BuildingSound])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
    (setv occupyList (geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList))
    (self.dropCellPositionHistory.addAll occupyList layerInterface)
    (setv rtsPlayerGameInput (rtsPlayerLayerInterface.getPlayerGameInput))
    (rtsPlayerGameInput.setSelectedRTSLayer layerInterface (self.getSelectedGeographicCellPosition))
    (layerManager.append layerInterface)
    (rtsPlayerLayerInterface.add (BuildingSound.getInstance))
    (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
      (. (GameNotificationEventHandler.getInstance) (fireEvent self.buildingGameNotificationEvent)))
    None)
  (defn isSurroundingCellsOffMap [self #^ RTSLayer layerInterface]
    (import org.allbinary.game.layer.GeographicMapCellPositionAreaBase [GeographicMapCellPositionAreaBase])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
    (setv occupyList (geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList))
    (setv surroundList (geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList))
    (setv occupySize (occupyList.size))
    (setv surroundSize (surroundList.size))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "occupySize: ")
    (stringBuffer.appendint occupySize)
    (stringBuffer.append " surroundSize: ")
    (stringBuffer.appendint surroundSize)
    (stringBuffer.append " surroundList: ")
    (stringBuffer.append (. (StringUtil.getInstance) (toString surroundList)))
    (self.logUtil.putF (str stringBuffer) self "isSurroundingCellsOffMap")
    (setv isSurroundOffMap False)
    (cond
      (and (= occupySize 1) (!= surroundSize 8))
        (setv isSurroundOffMap True)
      (and (= occupySize 4) (!= surroundSize 12))
        (setv isSurroundOffMap True))
    (if (or (= occupySize 0) isSurroundOffMap)
      (return True)
      (return False))
    None))

; from org.allbinary.game.input.RTSPlayerGameInput import RTSPlayerGameInput
; from org.allbinary.game.layer.DemoLockedWithCostLayerInterfaceFactoryInterface import DemoLockedWithCostLayerInterfaceFactoryInterface
; from org.allbinary.game.layer.GeographicMapCellPositionAreaBase import GeographicMapCellPositionAreaBase
; from org.allbinary.game.layer.RTSGameStrings import RTSGameStrings
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.layer.capital.Capital import Capital
; from org.allbinary.game.layer.item.LayerInterfaceFactoryImageItem import LayerInterfaceFactoryImageItem
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.media.audio.BuildingSound import BuildingSound
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.logic.system.security.licensing.LockedFeatureNotificationUtil import LockedFeatureNotificationUtil
; from org.allbinary.logic.system.security.licensing.LockedUtil import LockedUtil
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.audio.ErrorSound import ErrorSound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory import DropCellPositionHistory
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory import RaceTrackGeographicMapCellTypeFactory

