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
; package org.allbinary.game.layer.building
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
(import org.allbinary.animation.RotationAnimationInterfaceCompositeInterface [RotationAnimationInterfaceCompositeInterface])
(import org.allbinary.game.tracking.TrackingEventListenerInterface [TrackingEventListenerInterface])
(defclass [java_inherited_overloads] BuildingLayer [#* (java_bases AdvancedRTSGameLayer RotationAnimationInterfaceCompositeInterface TrackingEventListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "buildingLevelCost" 0))
    (. (vars self) (setdefault "productivity" 0))
    (. (vars self) (setdefault "efficiency" 0))
    (. (vars self) (setdefault "efficiencyPerLevel" 0))
    (. (vars self) (setdefault "trackingEvent" None))
    (. (vars self) (setdefault "damageFloaters" None))
    (. (vars self) (setdefault "damageFloatersPaintableInterface" None))
    (. (vars self) (setdefault "healthBar" None))
    (. (vars self) (setdefault "pathsHashtable" None))
    (. (vars self) (setdefault "local" False))
    (. (vars self) (setdefault "timeDelayHelper" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (when (not-in "buildingLevelCost" (vars self))
      (setv self.buildingLevelCost 0))
    (when (not-in "productivity" (vars self))
      (setv self.productivity 0))
    (when (not-in "efficiency" (vars self))
      (setv self.efficiency 0))
    (when (not-in "efficiencyPerLevel" (vars self))
      (setv self.efficiencyPerLevel 0))
    (when (not-in "trackingEvent" (vars self))
      (setv self.trackingEvent None))
    (when (not-in "damageFloaters" (vars self))
      (setv self.damageFloaters None))
    (when (not-in "damageFloatersPaintableInterface" (vars self))
      (setv self.damageFloatersPaintableInterface None))
    (when (not-in "healthBar" (vars self))
      (setv self.healthBar None))
    (when (not-in "pathsHashtable" (vars self))
      (setv self.pathsHashtable None))
    (when (not-in "local" (vars self))
      (setv self.local False))
    (setv self.timeDelayHelper (TimeDelayHelper 3000))
    None)
  (defn [staticmethod] createSimulated []
    (import org.allbinary.game.layer.building.SimulatedBuildingPropertiesFactory [SimulatedBuildingPropertiesFactory])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.animation.NullIndexedAnimationFactory [NullIndexedAnimationFactory])
    (import org.allbinary.game.identification.GroupFactory [GroupFactory])
    (import org.allbinary.game.input.form.NullRTSFormInputFactory [NullRTSFormInputFactory])
    (import org.allbinary.game.layer.AdvancedRTSProperties [AdvancedRTSProperties])
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (setv nullAnimationInterfaceFactoryInterface (NullAnimationFactory.getFactoryInstance))
    (setv nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance))
    (return (BuildingLayer RemoteInfo.REMOTE_INFO (SimulatedBuildingPropertiesFactory.getInstance) (AdvancedRTSProperties.createPropertiesSimulated) (. (GroupFactory.getInstance) NULL_GROUP_ARRAY) (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING) Health.NULL_HEALTH (NullRTSFormInputFactory.getInstance) nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance) RectangleFactory.SINGLETON 0 0)))
  (defn __init__ [self #^ RemoteInfo remoteInfo #^ BuildingPropertiesFactory buildingPropertiesFactory #^ AdvancedRTSProperties advancedRTSProperties #^ (get list Group) groupInterface #^ str rootName #^ str name #^ Health healthInterface #^ RTSFormInput rtsFormInput #^ AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface #^ ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface #^ Rectangle rectangle #^ int x #^ int y]
    (__class__._java_defaults self)
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (import org.allbinary.game.layer.AdvancedRTSProperties [AdvancedRTSProperties])
    (import org.allbinary.game.layer.CollidableRTSBehavior [CollidableRTSBehavior])
    (import org.allbinary.game.layer.waypoint.Waypoint [Waypoint])
    (import org.allbinary.game.view.TileLayerPositionIntoViewPosition [TileLayerPositionIntoViewPosition])
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.media.audio.SelectSound [SelectSound])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (. (super) (__init__ remoteInfo NullPathFindingLayer.NULL_PATH_FINDING_LAYER advancedRTSProperties groupInterface rootName name healthInterface rtsFormInput animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y (TileLayerPositionIntoViewPosition)))
    (__class__._init_fields self)
    (self.setCollidableInferface (CollidableRTSBehavior True))
    (. (self.getWaypointBehavior) (setWaypoint (Waypoint self (SelectSound.getInstance))))
    (setv self.damageFloaters (buildingPropertiesFactory.getDamageFloaters self))
    (setv self.damageFloatersPaintableInterface buildingPropertiesFactory.damageFloatersPaintableInterface)
    (setv self.healthBar (buildingPropertiesFactory.getHealthBar self))
    (setv self.pathsHashtable (buildingPropertiesFactory.getHashtable))
    (self.setMaxLevel 30)
    (self.setProductivity 1)
    (self.setEfficiency (self.calculateEfficiency))
    (setv self.efficiencyPerLevel (buildingPropertiesFactory.getEfficiencyPerLevel self))
    (setv self.efficiency self.efficiencyPerLevel)
    (self.generateMoveOutOfBuildAreaPaths)
    (setv self.trackingEvent (buildingPropertiesFactory.getTrackingEvent self))
    None)
  (defn initVisibility [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface]
    (import org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface [AdvancedRTSPlayerLayerInterface])
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (setv advancedRTSPlayerLayerInterface rtsPlayerLayerInterface)
    (if (java_predicate advancedRTSPlayerLayerInterface "isLocalPlayer")
      (do
        (setv self.local True)
        (self.addVisibility))
      (setv self.local False))
    (java_super_call (super) "initVisibility" rtsPlayerLayerInterface)
    None)
  (defn construct [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (java_super_call (super) "construct" rtsPlayerLayerInterface)
    (. (TrackingEventHandler.getInstance) (addListenerInterface self))
    None)
  (defn onMovement [self #^ TrackingEvent trackingEvent]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (try
      (setv layerInterface (trackingEvent.getLayerInterface))
      (when (!= (get (layerInterface.getGroupInterface) 0) (get (self.getGroupInterface) 0))
        (layerInterface.onMovementFound self.trackingEvent))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onMovement" e)))
    None)
  (defn processBuiltTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.ag.weapon.media.audio.ExplosionBasicSound [ExplosionBasicSound])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (when (java_predicate (self.getHealthInterface) "isDamaged")
      (self.setAnimationInterface self.destroyAnimationInterface))
    (if (not (java_predicate (self.getHealthInterface) "isAlive"))
      (if (java_predicate self "isReadyForExplosion")
        (do
          (setv currentFrame (self.destroyAnimationInterface.getFrame))
          (setv size (- (self.destroyAnimationInterface.getSize) 1))
          (if (and (= currentFrame size) (not (java_predicate self.timeDelayHelper "isTimeTNT")))
            (when (not (java_predicate (self.getHealthInterface) "isAlive"))
              (self.setDestroyed True))
            (self.destroyAnimationInterface.nextFrame)))
        (do
          (self.setAnimationInterface self.destroyAnimationInterface)
          (. (SecondaryPlayerQueueFactory.getInstance) (add (ExplosionBasicSound.getInstance)))
          (self.shakeListener.onSmallShakeEvent)
          (self.vibration.vibrate self.duration 0 0)
          (self.timeDelayHelper.setStartTimeTNT)
          (self.setReadyForExplosion True)))
      (java_super_call (super) "processBuiltTick" allBinaryLayerManager))
    (self.indexedButShouldBeRotationAnimationInterface.nextFrame)
    None)
  (defn calculateEfficiency [self]
    (return self.efficiencyPerLevel))
  (defn getCost [self]
    (import org.allbinary.game.layer.RTSLayerUtil [RTSLayerUtil])
    (setv total (. (RTSLayerUtil.getInstance) (getCostExponential (int (* (self.getLevel) (self.getBuildingLevelCost))))))
    (return (if (and (<= (setx _jw total) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getDowngradeCost [self]
    (import org.allbinary.game.layer.RTSLayerUtil [RTSLayerUtil])
    (setv downgradeCost (. (RTSLayerUtil.getInstance) (getCostExponential (int (* (- (self.getLevel) 1) (self.getBuildingLevelCost))))))
    (self.logUtil.putF (+ "Cost: " (str downgradeCost)) self "getDowngradeCost")
    (return (java_idiv (if (and (<= (setx _jw (* (if (and (<= (setx _jw downgradeCost) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 9)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 10)))
  (defn getUpgradeCost [self]
    (import org.allbinary.game.layer.RTSLayerUtil [RTSLayerUtil])
    (setv upgradeCost (. (RTSLayerUtil.getInstance) (getCostExponential (int (* (+ (self.getLevel) 1) (self.getBuildingLevelCost))))))
    (return (if (and (<= (setx _jw upgradeCost) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn downgrade [self]
    (java_super_call (super) "downgrade")
    (self.setProductivity (if (and (<= (setx _jw (- (self.getProductivity) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (self.setEfficiency (if (and (<= (setx _jw (- (self.getEfficiency) (self.calculateEfficiency))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (. (self.getHealthInterface) (setMaxHealth (- (. (self.getHealthInterface) (getMaxHealth)) (* (+ (self.getLevel) 1) 100))))
    None)
  (defn upgrade [self]
    (java_super_call (super) "upgrade")
    (self.setProductivity (if (and (<= (setx _jw (+ (self.getProductivity) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (self.setEfficiency (if (and (<= (setx _jw (+ (self.getEfficiency) (self.calculateEfficiency))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (. (self.getHealthInterface) (setMaxHealth (+ (. (self.getHealthInterface) (getMaxHealth)) (* (self.getLevel) 100))))
    None)
  (defn getBuildingLevelCost [self]
    (return self.buildingLevelCost))
  (defn setBuildingLevelCost [self #^ int buildingLevelCost]
    (setv self.buildingLevelCost buildingLevelCost)
    None)
  (defn getProductivity [self]
    (return self.productivity))
  (defn setProductivity [self #^ int productivity]
    (setv self.productivity productivity)
    None)
  (defn getEfficiency [self]
    (return self.efficiency))
  (defn setEfficiency [self #^ int efficiency]
    (setv self.efficiency efficiency)
    None)
  (defn generateMoveOutOfBuildAreaPaths [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.direction.DirectionFactory [DirectionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil [GeographicMapDirectionUtil])
    (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
    (setv occupyList (self.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList))
    (setv surroundList (self.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList))
    (setv NO_DIRECTION (. (DirectionFactory.getInstance) NO_DIRECTION))
    (setv geographicMapDirectionUtil (GeographicMapDirectionUtil.getInstance))
    (setv pathsList None)
    (setv occupyGeographicMapCellPosition None)
    (setv surroundGeographicMapCellPosition None)
    (setv list_ None)
    (for [index2 (range (if (and (<= (setx _jw (- (occupyList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv pathsList (BasicArrayListD))
      (setv occupyGeographicMapCellPosition (occupyList.get index2))
      (for [index (range (if (and (<= (setx _jw (- (surroundList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (setv surroundGeographicMapCellPosition (surroundList.get index))
        (when (is-not (geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition surroundGeographicMapCellPosition occupyGeographicMapCellPosition) NO_DIRECTION)
          (setv list_ (BasicArrayListS 1))
          (list_.add surroundGeographicMapCellPosition)
          (pathsList.add list_)))
      (self.pathsHashtable.put occupyGeographicMapCellPosition pathsList))
    None)
  (defn getMoveOutOfBuildAreaPath [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv pathsList (self.pathsHashtable.get geographicMapCellPosition))
    (return pathsList))
  (defn getEndGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (self.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList)))
  (defn shouldHandleStartSameAsEnd [self]
    (return False))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (when (java_predicate self "isVisible")
      (java_super_call (super) "paint" graphics)
      (self.damageFloatersPaintableInterface.paint graphics)
      (self.healthBar.paint graphics))
    None)
  (defn damage [self #^ int damage #^ int damageType]
    (java_super_call (super) "damage" damage damageType)
    (self.damageFloaters.add damage)
    (when (> damage 0)
      (. (self.getHealthInterface) (damage damage)))
    None)
  (defn getDamage [self #^ int damageType]
    (return 0))
  (defn addVisibility [self]
    (import org.allbinary.game.input.form.VisibleCellPositionsSingleton [VisibleCellPositionsSingleton])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.GeographicMapCellPositionAreaBase [GeographicMapCellPositionAreaBase])
    (setv geographicMapCellPositionArea self.geographicMapCellPositionAreaBase)
    (setv occupyList (geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList))
    (. (VisibleCellPositionsSingleton.getInstance) (addStationaryCellPositions occupyList))
    (setv surroundList (geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList))
    (. (VisibleCellPositionsSingleton.getInstance) (addStationaryCellPositions surroundList))
    None)
  (defn removeVisibility [self]
    (import org.allbinary.game.input.form.VisibleCellPositionsSingleton [VisibleCellPositionsSingleton])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv occupyList (self.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList))
    (. (VisibleCellPositionsSingleton.getInstance) (removeStationaryCellPositions occupyList))
    (setv surroundList (self.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList))
    (. (VisibleCellPositionsSingleton.getInstance) (removeStationaryCellPositions surroundList))
    None)
  (defn setDestroyed [self #^ bool destroyed]
    (import org.allbinary.ag.weapon.media.audio.ExplosionBasicSound [ExplosionBasicSound])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory [DropCellPositionHistory])
    (java_super_call (super) "setDestroyed" destroyed)
    (when (java_predicate self "isDestroyed")
      (. (DropCellPositionHistory.getInstance) (removeAll self))
      (. (TrackingEventHandler.getInstance) (removeListener self))
      (when self.local
        (self.removeVisibility))
      (when (not (java_predicate (self.getHealthInterface) "isAlive"))
        (setv damage (. (self.getHealthInterface) (getMaxHealth)))
        (when (> damage 10)
          (. (SecondaryPlayerQueueFactory.getInstance) (add (ExplosionBasicSound.getInstance)))
          (cond
            (< damage 100)
              (do
                (self.shakeListener.onSmallShakeEvent)
                (self.vibration.vibrate self.duration 0 0))
            (< damage 1000)
              (do
                (self.shakeListener.onMediumShakeEvent)
                (self.vibration.vibrate (if (and (<= (setx _jw (* self.duration 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0 0))
            (< damage 3000)
              (do
                (self.shakeListener.onLargeShakeEvent)
                (self.vibration.vibrate (if (and (<= (setx _jw (* self.duration 4)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0 0))))))
    None)
  (defn createHudPaintable [self]
    (import org.allbinary.game.layer.building.BuildingInfoHudPaintable [BuildingInfoHudPaintable])
    (import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
    (setv buildingInfoHudPaintable (BuildingInfoHudPaintable.getInstance))
    (buildingInfoHudPaintable.setBasicColorP (self.allBinaryGameLayerManagerP.getForegroundBasicColor))
    (buildingInfoHudPaintable.setRtsLayer self)
    (return buildingInfoHudPaintable))
  (defn getHudPaintable [self]
    (import org.allbinary.game.layer.building.BuildingInfoHudPaintable [BuildingInfoHudPaintable])
    (import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
    (setv buildingInfoHudPaintable (BuildingInfoHudPaintable.getInstance))
    (return buildingInfoHudPaintable))
  (defn getType [self]
    (return (BuildingLayer.getStaticType)))
  (defn [staticmethod] getStaticType []
    (return 2))
  (defn getRotationAnimationInterface [self]
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (return (java_super_call (super) "getRotationAnimationInterface")))
  (defn setFrame [self #^ int index]
    (java_super_call (super) "setFrame" index)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.ag.weapon.media.audio.ExplosionBasicSound import ExplosionBasicSound
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.animation.NullIndexedAnimationFactory import NullIndexedAnimationFactory
; from org.allbinary.game.identification.GroupFactory import GroupFactory
; from org.allbinary.game.input.form.NullRTSFormInputFactory import NullRTSFormInputFactory
; from org.allbinary.game.input.form.RTSFormInput import RTSFormInput
; from org.allbinary.game.input.form.VisibleCellPositionsSingleton import VisibleCellPositionsSingleton
; from org.allbinary.game.layer.AdvancedRTSPlayerLayerInterface import AdvancedRTSPlayerLayerInterface
; from org.allbinary.game.layer.AdvancedRTSProperties import AdvancedRTSProperties
; from org.allbinary.game.layer.CollidableRTSBehavior import CollidableRTSBehavior
; from org.allbinary.game.layer.RTSLayerUtil import RTSLayerUtil
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.layer.SelectionHudPaintable import SelectionHudPaintable
; from org.allbinary.game.layer.waypoint.Waypoint import Waypoint
; from org.allbinary.game.view.TileLayerPositionIntoViewPosition import TileLayerPositionIntoViewPosition
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
; from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.direction.DirectionFactory import DirectionFactory
; from org.allbinary.game.combat.damage.DamageFloaters import DamageFloaters
; from org.allbinary.game.health.Health import Health
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.layer.GeographicMapCellPositionAreaBase import GeographicMapCellPositionAreaBase
; from org.allbinary.game.layer.NullPathFindingLayer import NullPathFindingLayer
; from org.allbinary.game.tracking.TrackingEvent import TrackingEvent
; from org.allbinary.game.tracking.TrackingEventHandler import TrackingEventHandler
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
; from org.allbinary.media.audio.SelectSound import SelectSound
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapDirectionUtil import GeographicMapDirectionUtil
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory import DropCellPositionHistory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.animation.RotationAnimation import RotationAnimation

