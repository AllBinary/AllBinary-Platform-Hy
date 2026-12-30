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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.game.input.form.BuildingRTSFormInput [BuildingRTSFormInput])
(defclass [java_inherited_overloads] BuildingAdvancedRTSFormInput [BuildingRTSFormInput]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "atLeastOneHouseGameNotificationEvent" None))
    (. (vars self) (setdefault "BUILD_BUILDING_RTS_LAYER_EVENT" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.RTSLayerEvent [RTSLayerEvent])
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (when (not-in "atLeastOneHouseGameNotificationEvent" (vars self))
      (setv self.atLeastOneHouseGameNotificationEvent None))
    (setv self.BUILD_BUILDING_RTS_LAYER_EVENT (RTSLayerEvent NullPathFindingLayer.NULL_PATH_FINDING_LAYER))
    None)
  (defn __init__ [self #^ (get list Group) groupInterface #^ bool isUnitProducer]
    (__class__._java_defaults self)
    (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.hud.event.GameNotificationEvent [GameNotificationEvent])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (. (super) (__init__ groupInterface isUnitProducer))
    (__class__._init_fields self)
    (setv basicColorFactory (BasicColorFactory.getInstance))
    (setv self.atLeastOneHouseGameNotificationEvent (GameNotificationEvent self "Build At Least One House First" (. (SmallIntegerSingletonFactory.getInstance) (getAt 2)) basicColorFactory.WHITE (. (BooleanFactory.getInstance) FALSE)))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    (setv geographicMapCompositeInterface allBinaryGameLayerManager)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (self.atLeastOneHouseGameNotificationEvent.setBasicColorP (geographicMapInterface.getForegroundBasicColor))
    None)
  (defn isPositionBlocked [self]
    (import org.allbinary.game.layer.waypoint.WaypointCellPositionHistory [WaypointCellPositionHistory])
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory [DropCellPositionHistory])
    (if (or (. (DropCellPositionHistory.getInstance) (isCellPositionWithDrop (self.getSelectedGeographicCellPosition))) (. (WaypointCellPositionHistory.getInstance) (isCellPositionWithDrop (self.getSelectedGeographicCellPosition))))
      (return True)
      (return False))
    None)
  (defn isBuildAttemptValid [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ RTSLayer layerInterface]
    (import org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers [AdvancedPlayerOwnedRTSLayers])
    (import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface [AdvancedRTSPlayerLayerInterface])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.hud.event.GameNotificationEventHandler [GameNotificationEventHandler])
    (import org.allbinary.media.audio.ErrorSound [ErrorSound])
    (setv advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
    (setv advancedPlayerOwnedRTSLayers (advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers))
    (setv totalHouses (. (advancedPlayerOwnedRTSLayers.getHouseList) (size)))
    (when (and (< totalHouses 1) (< (. (layerInterface.getName) (find " House")) 0))
      (rtsPlayerLayerInterface.add (ErrorSound.getInstance))
      (when (not (rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface))
        (. (GameNotificationEventHandler.getInstance) (fireEvent self.atLeastOneHouseGameNotificationEvent)))
      (return False))
    (return (java_super_call (super) "isBuildAttemptValid" rtsPlayerLayerInterface layerInterface)))
  (defn add [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface #^ AllBinaryLayerManager layerManager #^ RTSLayer layerInterface]
    (import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface [AdvancedRTSPlayerLayerInterface])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.building.event.BuildingEventHandler [BuildingEventHandler])
    (import org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler [LocalPlayerBuildingEventHandler])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (self.BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer layerInterface)
    (. (BuildingEventHandler.getInstance) (fireEvent self.BUILD_BUILDING_RTS_LAYER_EVENT))
    (when (java_predicate rtsPlayerLayerInterface "isLocalPlayer")
      (. (LocalPlayerBuildingEventHandler.getInstance) (fireEvent self.BUILD_BUILDING_RTS_LAYER_EVENT)))
    (java_super_call (super) "add" rtsPlayerLayerInterface layerManager layerInterface)
    None))

; from org.allbinary.game.layer.AdvancedPlayerOwnedRTSLayers import AdvancedPlayerOwnedRTSLayers
; from org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface import AdvancedRTSPlayerLayerInterface
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.layer.building.event.BuildingEventHandler import BuildingEventHandler
; from org.allbinary.game.layer.building.event.LocalPlayerBuildingEventHandler import LocalPlayerBuildingEventHandler
; from org.allbinary.game.layer.waypoint.WaypointCellPositionHistory import WaypointCellPositionHistory
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.NullPathFindingLayer import NullPathFindingLayer
; from org.allbinary.game.layer.hud.event.GameNotificationEvent import GameNotificationEvent
; from org.allbinary.game.layer.hud.event.GameNotificationEventHandler import GameNotificationEventHandler
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.media.audio.ErrorSound import ErrorSound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory import DropCellPositionHistory

