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
; package org.allbinary.game.input.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
(defclass [java_inherited_overloads] WaypointRTSFormInput [RTSFormInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "WAYPOINT_EVENT" None))
    (. (vars self) (setdefault "dragToSpotGameNotificationEvent" None))
    (. (vars self) (setdefault "spotTakenGameNotificationEvent" None))
    (. (vars self) (setdefault "buildingCollisionGameNotificationEvent" None))
    (. (vars self) (setdefault "roadCollisionGameNotificationEvent" None))
    (. (vars self) (setdefault "newWaypointGameNotificationEvent" None))
    (. (vars self) (setdefault "noMoneyGameNotificationEvent" None))
    (. (vars self) (setdefault "isPrimaryWaypointCreator" False))
    (. (vars self) (setdefault "stickyAssociatedRtsLayer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.RTSLayerEvent [RTSLayerEvent])
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (import org.allbinary.game.layer.NullRTSLayer [NullRTSLayer])
    (setv self.WAYPOINT_EVENT (RTSLayerEvent NullRTSLayer.NULL_RTS_LAYER))
    (when (not-in "dragToSpotGameNotificationEvent" (vars self))
      (setv self.dragToSpotGameNotificationEvent None))
    (when (not-in "spotTakenGameNotificationEvent" (vars self))
      (setv self.spotTakenGameNotificationEvent None))
    (when (not-in "buildingCollisionGameNotificationEvent" (vars self))
      (setv self.buildingCollisionGameNotificationEvent None))
    (when (not-in "roadCollisionGameNotificationEvent" (vars self))
      (setv self.roadCollisionGameNotificationEvent None))
    (when (not-in "newWaypointGameNotificationEvent" (vars self))
      (setv self.newWaypointGameNotificationEvent None))
    (when (not-in "noMoneyGameNotificationEvent" (vars self))
      (setv self.noMoneyGameNotificationEvent None))
    (when (not-in "isPrimaryWaypointCreator" (vars self))
      (setv self.isPrimaryWaypointCreator False))
    (setv self.stickyAssociatedRtsLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    None)
  (defn __init__ [self #^ (get list Group) groupInterface #^ bool isPrimaryWaypointCreator]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.RTSGameStrings [RTSGameStrings])
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (. (super) (__init__ groupInterface))
    (__class__._init_fields self)
    (setv self.isPrimaryWaypointCreator isPrimaryWaypointCreator)
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv basicColorFactory (BasicColorFactory.getInstance))
    (setv self.dragToSpotGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) DRAG_TO_SPOT) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    (setv self.spotTakenGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) SPOT_TAKEN) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    (setv self.buildingCollisionGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) BUILDING_COLLISION) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    (setv self.roadCollisionGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) ROAD_COLLISION) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    (setv self.newWaypointGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) NEW_WAYPOINT) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    (setv self.noMoneyGameNotificationEvent (GameNotificationEvent self (. (RTSGameStrings.getInstance) NO_MONEY) (smallIntegerSingletonFactory.getAt 2) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    (setv geographicMapCompositeInterface allBinaryGameLayerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (self.dragToSpotGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.spotTakenGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.buildingCollisionGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.roadCollisionGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.newWaypointGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    (self.noMoneyGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    None)
  (defn processAtPoint [self #^ CollidableDestroyableDamageableLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ GPoint point]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (java_super_call (super) "process" layerManager)
    (if (or (java_predicate self "isStickyItemSelected") (is associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
      (if (and (java_predicate self "isStickyItemSelected") (is associatedRtsLayer (CollidableDestroyableDamageableLayer.getNullInstance)))
        (do
          (setv geographicMapCompositeInterface layerManager)
          (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
          (setv allBinaryTiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
          (setv x (+ (point.getX) (allBinaryTiledLayer.getXP)))
          (setv y (+ (point.getY) (allBinaryTiledLayer.getYP)))
          (setv geographicMapCellPosition (geographicMapInterface.getCellPositionAtXY x y))
          (self.processCellPosition rtsPlayerLayerInterface layerManager geographicMapCellPosition))
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.dragToSpotGameNotificationEvent))))
      (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
        (. (GameNotificationEventHandler.getInstance) (fireEvent self.spotTakenGameNotificationEvent))))
    None)
  (defn processCellPosition [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (setv itemIndex (self.getSelectedStickyItemIndex))
    (if (is (get self.newUnconstructedRTSLayerInterfaceArray itemIndex) (CollidableDestroyableDamageableLayer.getNullInstance))
      (self.newUnconstructedRTSLayerInterfaceArray.__setitem__ itemIndex (self.getInstance layerManager (self.getSelectedStickyItem) geographicMapCellPosition))
      (do
        (setv cellPoint (geographicMapCellPosition.getPoint))
        (setv rtsLayer (get self.newUnconstructedRTSLayerInterfaceArray itemIndex))
        (rtsLayer.setPosition (cellPoint.getX) (cellPoint.getY) (rtsLayer.getZP))
        (setv geographicMapCompositeInterface rtsLayer.allBinaryGameLayerManagerP)
        (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
        (rtsLayer.geographicMapCellPositionAreaBase.update geographicMapInterface)))
    (self.attemptBuild rtsPlayerLayerInterface layerManager (get self.newUnconstructedRTSLayerInterfaceArray itemIndex) itemIndex)
    None)
  (defn processStickyGameSpecific [self #^ CollidableDestroyableDamageableLayer associatedRtsLayer #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ ABCustomItem item #^ int index]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.layer.Layer [Layer])
    (self.logUtil.putF (+ "Set Sticking Item: " (java_str item)) self "processSticky")
    (self.setSelectedStickyItem item)
    (self.setSelectedStickyItemIndex index)
    (self.setStickyItemSelected True)
    (setv self.stickyAssociatedRtsLayer associatedRtsLayer)
    (. (self.getHashtable) (put Layer.ID associatedRtsLayer))
    None)
  (defn attemptBuild [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ RTSLayer layerInterface #^ int itemIndex]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.game.input.RTSPlayerGameInput [RTSPlayerGameInput])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface [AdvancedRTSPlayerLayerInterface])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.capital.Capital [Capital])
    (import org.allbinary.game.layer.waypoint.WaypointCellPositionHistory [WaypointCellPositionHistory])
    (import org.allbinary.game.layer.waypoint.WaypointLayer [WaypointLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.GeographicMapCellPositionAreaBase [GeographicMapCellPositionAreaBase])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellType [GeographicMapCellType])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory [DropCellPositionHistory])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory [RaceTrackGeographicMapCellTypeFactory])
    (self.logUtil.putF (+ "Layer: " (java_str layerInterface)) self "attemptBuild")
    (when (is layerInterface None)
      (self.logUtil.put "Layer was null" self "attemptBuild" (Exception))
      (return False))
    (setv geographicMapCellPositionArea layerInterface.geographicMapCellPositionAreaBase)
    (setv list_ (geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList))
    (when (or (. (DropCellPositionHistory.getInstance) (anyCellPositionWithDrop list_)) (. (WaypointCellPositionHistory.getInstance) (anyCellPositionWithDrop list_)))
      (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
      (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
        (. (GameNotificationEventHandler.getInstance) (fireEvent self.buildingCollisionGameNotificationEvent)))
      (return False))
    (setv geographicMapCompositeInterface layerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv raceTrackGeographicMapCellTypeFactory (geographicMapInterface.getGeographicMapCellTypeFactory))
    (setv geographicMapCellType None)
    (setv index (list_.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv geographicMapCellType (geographicMapInterface.getCellTypeAt (list_.get index)))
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
        (. (WaypointCellPositionHistory.getInstance) (addList list_ layerInterface))
        (setv geographicMapCellPosition (geographicMapInterface.getCellPositionAtXY (layerInterface.getXP) (layerInterface.getYP)))
        (setv waypointLayer layerInterface)
        (self.addWayPoint waypointLayer)
        (setv rtsPlayerGameInput (rtsPlayerLayerInterface.getPlayerGameInput))
        (rtsPlayerGameInput.setSelectedRTSLayer layerInterface geographicMapCellPosition)
        (setv advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
        (. (advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers) (addWaypoint layerInterface))
        (layerManager.append layerInterface)
        (setv waypointAvancedRTSGameLayer waypointLayer)
        (rtsPlayerLayerInterface.add (. (waypointAvancedRTSGameLayer.getWaypointBehavior) (getWaypoint) (getSound)))
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.newWaypointGameNotificationEvent)))
        (return True))
      (do
        (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
        (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
          (. (GameNotificationEventHandler.getInstance) (fireEvent self.noMoneyGameNotificationEvent)))
        (return False)))
    None)
  (defn addWayPoint [self #^ WaypointLayer layerInterface]
    (import org.allbinary.game.input.form.PrimaryWaypointHelper [PrimaryWaypointHelper])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.RTSLayerUtil [RTSLayerUtil])
    (import org.allbinary.game.layer.waypoint.WaypointLayer [WaypointLayer])
    (import org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory [WaypointEventHandlerFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stickyAssociatedAdvandedRtsLayer self.stickyAssociatedRtsLayer)
    (setv list_ (. (stickyAssociatedAdvandedRtsLayer.getWaypointBehavior) (getOwnedWaypointList)))
    (. (RTSLayerUtil.getInstance) (destroyAndClear list_))
    (list_.add layerInterface)
    (when self.isPrimaryWaypointCreator
      (. (PrimaryWaypointHelper.getInstance) (setWaypointLayer layerInterface)))
    (self.WAYPOINT_EVENT.setRtsLayer layerInterface)
    (. (WaypointEventHandlerFactory.getInstance (get (layerInterface.getGroupInterface) 0)) (fireEvent self.WAYPOINT_EVENT))
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.game.input.RTSPlayerGameInput import RTSPlayerGameInput
; from org.allbinary.game.layer.AdvancedRTSGameLayer import AdvancedRTSGameLayer
; from org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface import AdvancedRTSPlayerLayerInterface
; from org.allbinary.game.layer.RTSGameStrings import RTSGameStrings
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
; from org.allbinary.game.layer.RTSLayerUtil import RTSLayerUtil
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.layer.capital.Capital import Capital
; from org.allbinary.game.layer.waypoint.WaypointCellPositionHistory import WaypointCellPositionHistory
; from org.allbinary.game.layer.waypoint.WaypointLayer import WaypointLayer
; from org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory import WaypointEventHandlerFactory
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.layer.GeographicMapCellPositionAreaBase import GeographicMapCellPositionAreaBase
; from org.allbinary.game.layer.NullPathFindingLayer import NullPathFindingLayer
; from org.allbinary.game.layer.NullRTSLayer import NullRTSLayer
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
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
; from org.allbinary.media.graphics.geography.map.GeographicMapCellType import GeographicMapCellType
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory import DropCellPositionHistory
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMapCellTypeFactory import RaceTrackGeographicMapCellTypeFactory

