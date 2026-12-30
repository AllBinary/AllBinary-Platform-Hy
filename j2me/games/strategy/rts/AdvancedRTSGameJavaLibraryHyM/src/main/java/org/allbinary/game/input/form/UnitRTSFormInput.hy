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
; Generated Code Do Not Modify
; package org.allbinary.game.input.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
(defclass [java_inherited_overloads] UnitRTSFormInput [RTSFormInput]
  (setv #^ int DECAL_ID None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "noMoneyGameNotificationEvent" None))
    (. (vars self) (setdefault "newUnitGameNotificationEvent" None))
    None)
  (defn _init_fields [self]
    (when (not-in "noMoneyGameNotificationEvent" (vars self))
      (setv self.noMoneyGameNotificationEvent None))
    (when (not-in "newUnitGameNotificationEvent" (vars self))
      (setv self.newUnitGameNotificationEvent None))
    None)
  (defn __init__ [self #^ (get list Group) groupInterface]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.RTSGameStrings [RTSGameStrings])
    (import org.allbinary.game.layer.waypoint.WorkWaypoint [WorkWaypoint])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (. (super) (__init__ groupInterface))
    (__class__._init_fields self)
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv basicColorFactory (BasicColorFactory.getInstance))
    (setv self.noMoneyGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) NO_MONEY) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    (setv self.newUnitGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) NEW_UNIT) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    (. (self.getHashtable) (put WorkWaypoint.ID (smallIntegerSingletonFactory.getAt 50)))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    (setv geographicMapCompositeInterface allBinaryGameLayerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (self.noMoneyGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.newUnitGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    None)
  (defn processGameSpecific [self #^ CollidableDestroyableDamageableLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ ABCustomItem item #^ int itemIndex]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface [AdvancedRTSPlayerLayerInterface])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.GeographicMapCellPositionAreaBase [GeographicMapCellPositionAreaBase])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.layer.Layer [Layer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (java_super_call (super) "process" layerManager)
    (setv associatedRtsLayer2 associatedRtsLayer)
    (setv geographicMapCellPositionArea associatedRtsLayer2.geographicMapCellPositionAreaBase)
    (setv geographicMapCellPosition (geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition))
    (. (self.getHashtable) (put Layer.ID associatedRtsLayer))
    (. (self.getHashtable) (put UnitRTSFormInput.DECAL_ID (rtsPlayerLayerInterface.getDecalBasicColor)))
    (if (is (get self.newUnconstructedRTSLayerInterfaceArray itemIndex) (CollidableDestroyableDamageableLayer.getNullInstance))
      (self.newUnconstructedRTSLayerInterfaceArray.__setitem__ itemIndex (self.getInstance layerManager item geographicMapCellPosition))
      (do
        (setv selectedCellPoint (geographicMapCellPosition.getPoint))
        (setv positionedLayer (get self.newUnconstructedRTSLayerInterfaceArray itemIndex))
        (positionedLayer.setPosition (selectedCellPoint.getX) (selectedCellPoint.getY) (positionedLayer.getZP))
        (setv geographicMapCompositeInterface positionedLayer.allBinaryGameLayerManagerP)
        (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
        (positionedLayer.geographicMapCellPositionAreaBase.update geographicMapInterface)))
    (setv cellPoint (geographicMapCellPosition.getMidPoint))
    (setv rtsLayer (get self.newUnconstructedRTSLayerInterfaceArray itemIndex))
    (rtsLayer.setPosition (- (cellPoint.getX) (rtsLayer.getHalfWidth)) (- (cellPoint.getY) (rtsLayer.getHalfHeight)) (rtsLayer.getZP))
    (self.attemptBuild associatedRtsLayer2 rtsPlayerLayerInterface layerManager rtsLayer itemIndex)
    None)
  (defn attemptBuild [self #^ RTSLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ RTSLayer layerInterface #^ int itemIndex]
    (import org.allbinary.game.input.form.AssignWaypointsUtil [AssignWaypointsUtil])
    (import org.allbinary.game.input.form.PlayersSingletonFactory [PlayersSingletonFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers [AdvancedPlayerOwnedRTSLayers])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface [AdvancedRTSPlayerLayerInterface])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.capital.Capital [Capital])
    (import org.allbinary.game.layer.unit.UnitLayer [UnitLayer])
    (import org.allbinary.media.audio.BuildingSound [BuildingSound])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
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
        (rtsPlayerLayerInterface.add (BuildingSound.getInstance))
        (capital.removeMoney cost)
        (. (AssignWaypointsUtil.getInstance) (set layerInterface associatedRtsLayer))
        (layerManager.appendAt layerInterface PlayersSingletonFactory.total)
        (setv advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
        (setv advancedPlayerOwnedRTSLayers (advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers))
        (advancedPlayerOwnedRTSLayers.addUnit layerInterface)
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.newUnitGameNotificationEvent))))
      (do
        (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.noMoneyGameNotificationEvent)))))
    None))

; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers import AdvancedPlayerOwnedRTSLayers
; from org.allbinary.game.layer.AdvancedRTSGameLayer import AdvancedRTSGameLayer
; from org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface import AdvancedRTSPlayerLayerInterface
; from org.allbinary.game.layer.RTSGameStrings import RTSGameStrings
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.layer.capital.Capital import Capital
; from org.allbinary.game.layer.unit.UnitLayer import UnitLayer
; from org.allbinary.game.layer.waypoint.WorkWaypoint import WorkWaypoint
; from org.allbinary.media.audio.BuildingSound import BuildingSound
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.GeographicMapCellPositionAreaBase import GeographicMapCellPositionAreaBase
; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.layer.Layer import Layer
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.media.audio.ErrorSound import ErrorSound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
(defn _UnitRTSFormInput_DECAL_ID []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 23))))

(lazy_static UnitRTSFormInput "DECAL_ID" _UnitRTSFormInput_DECAL_ID)

