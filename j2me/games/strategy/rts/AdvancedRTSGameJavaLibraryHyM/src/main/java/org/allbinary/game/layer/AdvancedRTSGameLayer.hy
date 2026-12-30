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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface [DestroyedEventListenerInterface])
(import org.allbinary.game.layer.RTSLayer [RTSLayer])
(defclass [java_inherited_overloads] AdvancedRTSGameLayer [#* (java_bases RTSLayer DestroyedEventListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "shakeListener" None))
    (. (vars self) (setdefault "vibration" None))
    (. (vars self) (setdefault "duration" 0))
    (. (vars self) (setdefault "parentLayer" None))
    (. (vars self) (setdefault "waypointBehaviorBase" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.tick.NullTickable [NullTickable])
    (when (not-in "shakeListener" (vars self))
      (setv self.shakeListener None))
    (when (not-in "vibration" (vars self))
      (setv self.vibration None))
    (when (not-in "duration" (vars self))
      (setv self.duration 0))
    (setv self.parentLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
    (setv self.waypointBehaviorBase (NullTickable.getInstance))
    None)
  (defn [staticmethod] createSimulated []
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (import org.allbinary.game.layer.AdvancedRTSProperties [AdvancedRTSProperties])
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.animation.NullIndexedAnimationFactory [NullIndexedAnimationFactory])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.identification.GroupFactory [GroupFactory])
    (import org.allbinary.game.input.form.NullRTSFormInputFactory [NullRTSFormInputFactory])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.game.view.TileLayerPositionIntoViewPosition [TileLayerPositionIntoViewPosition])
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv nullAnimationInterfaceFactoryInterface (NullAnimationFactory.getFactoryInstance))
    (setv nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance))
    (return (AdvancedRTSGameLayer RemoteInfo.REMOTE_INFO NullPathFindingLayer.NULL_PATH_FINDING_LAYER (AdvancedRTSProperties.createPropertiesSimulated) (. (GroupFactory.getInstance) NULL_GROUP_ARRAY) (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING) Health.NULL_HEALTH (NullRTSFormInputFactory.getInstance) nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance) RectangleFactory.SINGLETON 0 0 (TileLayerPositionIntoViewPosition))))
  (defn __init__ [self #^ RemoteInfo remoteInfo #^ PathFindingLayerInterface parentLayer #^ AdvancedRTSProperties advancedRTSProperties #^ (get list Group) groupInterface #^ str rootName #^ str name #^ Health healthInterface #^ RTSFormInput rtsFormInput #^ AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface #^ ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface #^ Rectangle rectangle #^ int x #^ int y #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ remoteInfo groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y viewPosition))
    (__class__._init_fields self)
    (self.setVisible False)
    (self.setWaypointBehavior (WaypointBehaviorBase))
    (setv self.shakeListener advancedRTSProperties.shakeListener)
    (setv self.vibration advancedRTSProperties.vibration)
    (setv self.duration advancedRTSProperties.duration)
    (self.setParentLayer parentLayer)
    None)
  (defn updateWaypointBehavior [self #^ BasicGeographicMap geographicMapInterface]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (java_super_call (super) "updateWaypointBehavior" geographicMapInterface)
    (. (self.getWaypointBehavior) (getWaypoint) (setAllBinaryGameLayerManager self.allBinaryGameLayerManagerP))
    None)
  (defn initVisibility [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface]
    (import org.allbinary.game.GameTypeFactory [GameTypeFactory])
    (setv advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
    (if (or (java_predicate advancedRTSPlayerLayerInterface "isLocalPlayer") (is (advancedRTSPlayerLayerInterface.getGameType) (. (GameTypeFactory.getInstance) BOT)))
      (self.setVisible True)
      (self.setVisible False))
    None)
  (defn construct [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface]
    (import org.allbinary.game.layer.building.event.BuildingEventHandler [BuildingEventHandler])
    (java_super_call (super) "construct" rtsPlayerLayerInterface)
    (self.initVisibility rtsPlayerLayerInterface)
    (. (BuildingEventHandler.getInstance) (addListenerInterface (. (self.getWaypointBehavior) (getWaypoint))))
    None)
  (defn setDestroyed [self #^ bool destroyed]
    (import org.allbinary.game.layer.RTSLayerUtil [RTSLayerUtil])
    (import org.allbinary.game.combat.destroy.event.DestroyedEventHandler [DestroyedEventHandler])
    (import org.allbinary.game.layer.building.event.BuildingEventHandler [BuildingEventHandler])
    (java_super_call (super) "setDestroyed" destroyed)
    (when (java_predicate self "isDestroyed")
      (. (BuildingEventHandler.getInstance) (removeListener (. (self.getWaypointBehavior) (getWaypoint))))
      (. (BuildingEventHandler.getInstance) (removeListener self))
      (. (DestroyedEventHandler.getInstance) (addListener self))
      (. (RTSLayerUtil.getInstance) (destroyAndClear (. (self.getWaypointBehavior) (getOwnedWaypointList)))))
    None)
  (defn getParentLayer [self]
    (return self.parentLayer))
  (defn setParentLayer [self #^ PathFindingLayerInterface parentLayer]
    (setv self.parentLayer parentLayer)
    None)
  (defn getWaypointBehavior [self]
    (return self.waypointBehaviorBase))
  (defn setWaypointBehavior [self #^ WaypointBehaviorBase unitWaypointHelper]
    (setv self.waypointBehaviorBase unitWaypointHelper)
    None)
  (defn getWaypointLogHelper [self]
    (import org.allbinary.game.layer.waypoint.WaypointLogHelper [WaypointLogHelper])
    (return self.waypointLogHelperP))
  (defn getWaypoint2LogHelper [self]
    (import org.allbinary.game.layer.waypoint.Waypoint2LogHelper [Waypoint2LogHelper])
    (return self.waypoint2LogHelperP))
  (defn getWaypointRunnableLogHelper [self]
    (import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper [WaypointRunnableLogHelper])
    (return self.waypointRunnableLogHelperP))
  (defn shouldAddWaypointFromBuilding [self]
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (when (is-not self.parentLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
      (setv parentAdvancedRTSGameLayer self.parentLayer)
      (when (!= (parentAdvancedRTSGameLayer.getType) 1)
        (return True)))
    (return False))
  (defn isWaypointListEmptyOrOnlyTargets [self]
    (when (!= (self.getType) 1)
      (return True))
    (return False))
  (defn buildingChase [self #^ AllBinaryLayer allbinaryLayer #^ GeographicMapCellPosition cellPosition]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.math.FrameUtil [FrameUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil [GeographicMapDirectionUtil])
    (setv geographicMapCellPosition (self.getCurrentGeographicMapCellPosition))
    (setv buildingDirection (. (GeographicMapDirectionUtil.getInstance) (getDirectionFromCellPositionToAdjacentCellPosition geographicMapCellPosition cellPosition)))
    (setv angleInfo (. (self.getRotationAnimationInterface) (getAngleInfoP)))
    (setv angle (. (FrameUtil.getInstance) (adjustAngleToFrameAngle (+ (angleInfo.getAngle) 90))))
    (setv gameKeyEventFactory (GameKeyEventFactory.getInstance))
    (cond
      (is buildingDirection (. (DirectionFactory.getInstance) UP))
        (do
          (self.rtsLayer2LogHelper.buildingAbove self)
          (if (and (> angle 180) (< angle 360))
            (do
              (self.rtsLayer2LogHelper.buildingChaseLeft self angle)
              (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.LEFT)))
              (when (<= angle 190)
                (return True)))
            (do
              (self.rtsLayer2LogHelper.buildingChaseRight self angle)
              (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.RIGHT)))
              (when (>= angle 170)
                (return True)))))
      (is buildingDirection (. (DirectionFactory.getInstance) DOWN))
        (do
          (self.rtsLayer2LogHelper.buildingDown self)
          (if (and (> angle 180) (< angle 360))
            (do
              (self.rtsLayer2LogHelper.buildingChaseLeft self angle)
              (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.RIGHT)))
              (when (> angle 315)
                (return True)))
            (do
              (self.rtsLayer2LogHelper.buildingChaseRight self angle)
              (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.LEFT)))
              (when (< angle 45)
                (return True)))))
      (is buildingDirection (. (DirectionFactory.getInstance) LEFT))
        (do
          (self.rtsLayer2LogHelper.buildingLeft)
          (if (and (> angle 90) (< angle 270))
            (do
              (self.rtsLayer2LogHelper.buildingChaseDown self angle)
              (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.LEFT)))
              (when (< angle 135)
                (return True)))
            (do
              (self.rtsLayer2LogHelper.buildingChaseUp self angle)
              (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.RIGHT)))
              (when (> angle 45)
                (return True)))))
      (is buildingDirection (. (DirectionFactory.getInstance) RIGHT))
        (do
          (self.rtsLayer2LogHelper.buildingRight)
          (if (and (> angle 90) (< angle 270))
            (do
              (self.rtsLayer2LogHelper.buildingChaseDown self angle)
              (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.RIGHT)))
              (when (> angle 225)
                (return True)))
            (do
              (self.rtsLayer2LogHelper.buildingChaseUp self angle)
              (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.LEFT)))
              (when (and (< angle 315) (> angle 180))
                (return True)))))
      True
        (return True))
    (return False))
  (defn getSurroundingGeographicMapCellPositionList [self]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (self.geographicMapCellPositionAreaBase.update geographicMapInterface)
    (return (self.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList)))
  (defn setSelected [self #^ bool selected]
    (import org.allbinary.game.layer.waypoint.Waypoint2LogHelper [Waypoint2LogHelper])
    (import org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper [Waypoint2SelectedLogHelper])
    (import org.allbinary.game.layer.waypoint.WaypointLogHelper [WaypointLogHelper])
    (import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper [WaypointRunnableLogHelper])
    (import org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper [WaypointRunnableSelectedLogHelper])
    (import org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper [WaypointSelectedLogHelper])
    (java_super_call (super) "setSelected" selected)
    (when self.debug
      (if selected
        (do
          (setv self.waypointLogHelperP (WaypointSelectedLogHelper.getInstance))
          (setv self.waypoint2LogHelperP (Waypoint2SelectedLogHelper.getInstance))
          (setv self.waypointRunnableLogHelperP (WaypointRunnableSelectedLogHelper.getInstance)))
        (do
          (setv self.waypointLogHelperP (WaypointLogHelper.getInstance))
          (setv self.waypoint2LogHelperP (Waypoint2LogHelper.getInstance))
          (setv self.waypointRunnableLogHelperP (WaypointRunnableLogHelper.getInstance)))))
    None)
  (defn onDestroyed [self #^ DestroyedEvent destroyedEvent]
    (import org.allbinary.game.combat.destroy.event.DestroyedEvent [DestroyedEvent])
    (import org.allbinary.game.combat.destroy.event.DestroyedEventHandler [DestroyedEventHandler])
    (import org.allbinary.game.layer.waypoint.WaypointBase [WaypointBase])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (try
      (setv layerInterface (destroyedEvent.getLayerInterface))
      (when (is layerInterface self)
        (. (DestroyedEventHandler.getInstance) (removeListener self))
        (setv waypoint (. (self.getWaypointBehavior) (getWaypoint)))
        (waypoint.reset))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onDestroyed" e)))
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.animation.NullIndexedAnimationFactory import NullIndexedAnimationFactory
; from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
; from org.allbinary.animation.transition.shake.ShakeAnimationListener import ShakeAnimationListener
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.game.GameTypeFactory import GameTypeFactory
; from org.allbinary.game.combat.destroy.event.DestroyedEvent import DestroyedEvent
; from org.allbinary.game.combat.destroy.event.DestroyedEventHandler import DestroyedEventHandler
; from org.allbinary.game.health.Health import Health
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.identification.GroupFactory import GroupFactory
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.input.form.NullRTSFormInputFactory import NullRTSFormInputFactory
; from org.allbinary.game.input.form.RTSFormInput import RTSFormInput
; from org.allbinary.game.layer.building.event.BuildingEventHandler import BuildingEventHandler
; from org.allbinary.game.layer.waypoint.Waypoint2LogHelper import Waypoint2LogHelper
; from org.allbinary.game.layer.waypoint.Waypoint2SelectedLogHelper import Waypoint2SelectedLogHelper
; from org.allbinary.game.layer.waypoint.WaypointBase import WaypointBase
; from org.allbinary.game.layer.waypoint.WaypointLogHelper import WaypointLogHelper
; from org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper import WaypointRunnableLogHelper
; from org.allbinary.game.layer.waypoint.WaypointRunnableSelectedLogHelper import WaypointRunnableSelectedLogHelper
; from org.allbinary.game.layer.waypoint.WaypointSelectedLogHelper import WaypointSelectedLogHelper
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.game.tick.NullTickable import NullTickable
; from org.allbinary.game.tick.TickableInterface import TickableInterface
; from org.allbinary.game.view.TileLayerPositionIntoViewPosition import TileLayerPositionIntoViewPosition
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.math.FrameUtil import FrameUtil
; from org.allbinary.media.AllBinaryVibrationME import AllBinaryVibrationME
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil import GeographicMapDirectionUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
(import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])

