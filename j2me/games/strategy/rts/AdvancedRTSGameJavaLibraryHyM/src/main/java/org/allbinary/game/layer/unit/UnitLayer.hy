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
; package org.allbinary.game.layer.unit
(import __future__ [annotations])
(import math)
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
(import org.allbinary.game.layer.building.event.BuildingEventListenerInterface [BuildingEventListenerInterface])
(import org.allbinary.game.tracking.TrackingEventListenerInterface [TrackingEventListenerInterface])
(defclass [java_inherited_overloads] UnitLayer [#* (java_bases AdvancedRTSGameLayer BuildingEventListenerInterface TrackingEventListenerInterface)]
  (setv #^ BasicArrayList partialPositionList None)
  (setv #^ int SENSOR_RANGE_MULTIPLIER 6)
  (setv #^ str MOVE "Moving")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "basicColorFactory" None))
    (. (vars self) (setdefault "groupCommonFactory" None))
    (. (vars self) (setdefault "layerPartialCellPositionsUtil" None))
    (. (vars self) (setdefault "layerDistanceUtil_pUnitLayer" None))
    (. (vars self) (setdefault "angleFactory" None))
    (. (vars self) (setdefault "cellPositionFactory" None))
    (. (vars self) (setdefault "maxResourceLoad" 0))
    (. (vars self) (setdefault "vehicleProperties" None))
    (. (vars self) (setdefault "accelerationBasicDecimal" None))
    (. (vars self) (setdefault "decelerationBasicDecimal" None))
    (. (vars self) (setdefault "trackingEvent" None))
    (. (vars self) (setdefault "damageFloaters" None))
    (. (vars self) (setdefault "damageFloatersPaintableInterface" None))
    (. (vars self) (setdefault "healthBar" None))
    (. (vars self) (setdefault "moveSoundInterface" None))
    (. (vars self) (setdefault "initResourceAnimation" None))
    (. (vars self) (setdefault "resourceAnimation" None))
    (. (vars self) (setdefault "initPathAnimation" None))
    (. (vars self) (setdefault "pathAnimation" None))
    (. (vars self) (setdefault "captionAnimationHelper" None))
    (. (vars self) (setdefault "decalAnimation" None))
    (. (vars self) (setdefault "waypointLayerInterfaceFactoryInterface" None))
    (. (vars self) (setdefault "resourceLoad" 0))
    (. (vars self) (setdefault "weaponRange" 0))
    (. (vars self) (setdefault "rtsLogHelper" None))
    (. (vars self) (setdefault "rotationAnimationInterfaceP" None))
    (. (vars self) (setdefault "movementAngle" None))
    (. (vars self) (setdefault "steeringInsideGeographicMapCellPosition" None))
    (. (vars self) (setdefault "sensorGeographicMapCellPositionList" None))
    (. (vars self) (setdefault "CAPITAL_EVENT" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.animation.NullIndexedAnimationFactory [NullIndexedAnimationFactory])
    (import org.allbinary.animation.caption.CaptionAnimationHelper [CaptionAnimationHelper])
    (import org.allbinary.game.identification.GroupCommonFactory [GroupCommonFactory])
    (import org.allbinary.game.layer.LayerCaptionResources [LayerCaptionResources])
    (import org.allbinary.game.layer.RTSLayerLogHelper [RTSLayerLogHelper])
    (import org.allbinary.game.layer.capital.event.CapitalEvent [CapitalEvent])
    (import org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil [LayerPartialCellPositionsUtil])
    (import org.allbinary.graphics.CellPositionFactory [CellPositionFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.LayerDistanceUtil [LayerDistanceUtil])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.basicColorFactory (BasicColorFactory.getInstance))
    (setv self.groupCommonFactory (GroupCommonFactory.getInstance))
    (setv self.layerPartialCellPositionsUtil (LayerPartialCellPositionsUtil.getInstance))
    (setv self.layerDistanceUtil_pUnitLayer (LayerDistanceUtil.getInstance))
    (setv self.angleFactory (AngleFactory.getInstance))
    (setv self.cellPositionFactory (CellPositionFactory.getInstance))
    (when (not-in "maxResourceLoad" (vars self))
      (setv self.maxResourceLoad 0))
    (when (not-in "vehicleProperties" (vars self))
      (setv self.vehicleProperties None))
    (setv self.accelerationBasicDecimal (BasicDecimal 1600))
    (setv self.decelerationBasicDecimal (BasicDecimal (- 1000)))
    (when (not-in "trackingEvent" (vars self))
      (setv self.trackingEvent None))
    (when (not-in "damageFloaters" (vars self))
      (setv self.damageFloaters None))
    (when (not-in "damageFloatersPaintableInterface" (vars self))
      (setv self.damageFloatersPaintableInterface None))
    (when (not-in "healthBar" (vars self))
      (setv self.healthBar None))
    (when (not-in "moveSoundInterface" (vars self))
      (setv self.moveSoundInterface None))
    (when (not-in "initResourceAnimation" (vars self))
      (setv self.initResourceAnimation None))
    (setv self.resourceAnimation (. (NullIndexedAnimationFactory.getFactoryInstance) (getInstance 0)))
    (when (not-in "initPathAnimation" (vars self))
      (setv self.initPathAnimation None))
    (setv self.pathAnimation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (setv self.captionAnimationHelper (CaptionAnimationHelper (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get (. (LayerCaptionResources.getInstance) RESOURCE)) (getInstance 0)) (- 23) (- 25) 6 0))
    (when (not-in "decalAnimation" (vars self))
      (setv self.decalAnimation None))
    (when (not-in "waypointLayerInterfaceFactoryInterface" (vars self))
      (setv self.waypointLayerInterfaceFactoryInterface None))
    (setv self.resourceLoad 0)
    (when (not-in "weaponRange" (vars self))
      (setv self.weaponRange 0))
    (setv self.rtsLogHelper (RTSLayerLogHelper.getInstance))
    (when (not-in "rotationAnimationInterfaceP" (vars self))
      (setv self.rotationAnimationInterfaceP None))
    (setv self.movementAngle self.angleFactory.NOT_ANGLE)
    (setv self.steeringInsideGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.sensorGeographicMapCellPositionList (BasicArrayListD))
    (setv self.CAPITAL_EVENT (CapitalEvent self))
    None)
  (defn __init__ [self #^ RemoteInfo remoteInfo #^ PathFindingLayerInterface parentLayer #^ AdvancedRTSProperties advancedRTSProperties #^ (get list Group) groupInterface #^ str rootName #^ str name #^ VehicleProperties vehicleProperties #^ Health healthInterface #^ int maxResourceLoad #^ Sound moveSoundInterface #^ LayerInterfaceFactoryInterface waypointLayerInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface decalAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface resourceAnimationInterfaceFactoryInterface #^ ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface #^ Rectangle rectangle #^ Direction direction #^ int x #^ int y #^ int z #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.unit.CollidableUnitBehavior [CollidableUnitBehavior])
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (import org.allbinary.direction.Direction [Direction])
    (import org.allbinary.game.combat.damage.DamageFloaters [DamageFloaters])
    (import org.allbinary.game.combat.damage.PtsDamageFloaters [PtsDamageFloaters])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.GameFeatureFactory [GameFeatureFactory])
    (import org.allbinary.game.graphics.hud.BasicHudFactory [BasicHudFactory])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.health.HealthBar [HealthBar])
    (import org.allbinary.game.health.HealthBarTwodAnimation [HealthBarTwodAnimation])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.input.form.WaypointRTSFormInput [WaypointRTSFormInput])
    (import org.allbinary.game.layer.AdvancedRTSProperties [AdvancedRTSProperties])
    (import org.allbinary.game.layer.LinePathRelativeAnimation [LinePathRelativeAnimation])
    (import org.allbinary.game.layer.PathAnimation [PathAnimation])
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.VehicleProperties [VehicleProperties])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.LayerInterfaceFactoryInterface [LayerInterfaceFactoryInterface])
    (import org.allbinary.media.audio.Sound [Sound])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ remoteInfo parentLayer advancedRTSProperties groupInterface rootName name healthInterface (WaypointRTSFormInput groupInterface True) animationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface rectangle x y viewPosition))
    (__class__._init_fields self)
    (self.setCollidableInferface (CollidableUnitBehavior True))
    (setv self.waypointLayerInterfaceFactoryInterface waypointLayerInterfaceFactoryInterface)
    (setv self.maxResourceLoad (int maxResourceLoad))
    (setv self.moveSoundInterface moveSoundInterface)
    (if (. (Features.getInstance) (isFeature (. (GameFeatureFactory.getInstance) DAMAGE_FLOATERS)))
      (do
        (setv self.damageFloaters (PtsDamageFloaters self))
        (setv self.damageFloatersPaintableInterface self.damageFloaters))
      (do
        (setv self.damageFloatersPaintableInterface (NullPaintable.getInstance))
        (setv self.damageFloaters (DamageFloaters))))
    (if (. (Features.getInstance) (isFeature (. (GameFeatureFactory.getInstance) HEALTH_BARS)))
      (setv self.healthBar (HealthBar self (self.getHealthInterface) (HealthBarTwodAnimation self (. (BasicHudFactory.getInstance) BOTTOMLEFT)) (- 1)))
      (setv self.healthBar (NullPaintable.getInstance)))
    (setv self.decalAnimation (decalAnimationInterfaceFactoryInterface.getInstance 0))
    (setv self.initResourceAnimation (resourceAnimationInterfaceFactoryInterface.getInstance 0))
    (self.initResourceAnimation.setFrameByDirection direction)
    (self.decalAnimation.setFrameByDirection direction)
    (setv self.rotationAnimationInterfaceP self.indexedButShouldBeRotationAnimationInterface)
    (self.rotationAnimationInterfaceP.setFrameByDirection direction)
    (self.setMaxLevel 12)
    (setv self.vehicleProperties vehicleProperties)
    (setv self.trackingEvent (TrackingEvent self))
    (setv self.initPathAnimation (PathAnimation self (LinePathRelativeAnimation.getInstance)))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    (self.initPathAnimation.setAllBinaryGameLayerManager allBinaryGameLayerManager)
    None)
  (defn updateWaypointBehavior [self #^ BasicGeographicMap geographicMapInterface]
    (import org.allbinary.game.layer.unit.UnitWaypointBehavior2 [UnitWaypointBehavior2])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.layer.AllBinaryGameLayerManager [AllBinaryGameLayerManager])
    (import org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint [MultipassNoCacheWaypoint])
    (import org.allbinary.game.layer.waypoint.NoCacheWaypoint [NoCacheWaypoint])
    (import org.allbinary.game.layer.waypoint.WaypointBase [WaypointBase])
    (import org.allbinary.layer.Layer [Layer])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.media.audio.AttackSound [AttackSound])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (. (StdUtil.getInstance) (createHashtable)))
    (hashtable.put self.groupCommonFactory.ID (self.getGroupInterface))
    (hashtable.put Layer.ID self)
    (hashtable.put AllBinaryGameLayerManager.ID self.allBinaryGameLayerManagerP)
    (self.setWaypointBehavior (UnitWaypointBehavior2 self (self.waypointLayerInterfaceFactoryInterface.getNextInstance hashtable self.x self.y self.z)))
    (setv features (Features.getInstance))
    (setv waypoint (if (java_predicate J2MEUtil "isHTML") (MultipassNoCacheWaypoint self (AttackSound.getInstance)) (NoCacheWaypoint self (AttackSound.getInstance))))
    (. (self.getWaypointBehavior) (setWaypoint waypoint))
    (java_super_call (super) "updateWaypointBehavior" geographicMapInterface)
    (self.initRangeHack)
    None)
  (defn construct [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface]
    (import org.allbinary.game.layer.RTSPlayerLayerInterface [RTSPlayerLayerInterface])
    (import org.allbinary.game.layer.building.event.BuildingEventHandler [BuildingEventHandler])
    (import org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory [WaypointEventHandlerFactory])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (java_super_call (super) "construct" rtsPlayerLayerInterface)
    (. (TrackingEventHandler.getInstance) (addListenerInterface self))
    (. (WaypointEventHandlerFactory.getInstance (get (self.getGroupInterface) 0)) (addListenerInterface (self.getUnitWaypointBehavior)))
    (. (BuildingEventHandler.getInstance) (addListenerInterface self))
    (. (self.getUnitWaypointBehavior) (setCurrentPathGeographicMapCellPosition (self.getCurrentGeographicMapCellPosition)))
    (self.updateSensorGeographicMapCellPositionList)
    (. (self.getUnitWaypointBehavior) (setLastPathGeographicMapCellPosition (. (self.getUnitWaypointBehavior) (getCurrentPathGeographicMapCellPosition))))
    None)
  (defn updateSensorGeographicMapCellPositionList [self]
    (import org.allbinary.game.input.form.VisibleCellPositionsSingleton [VisibleCellPositionsSingleton])
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory [BasicGeographicMapCellPositionFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (when (. (VisibleCellPositionsSingleton.getInstance) (shouldProcess))
      (setv currentGeographicMapCellPosition (self.getCurrentGeographicMapCellPosition))
      (self.sensorGeographicMapCellPositionList.clear)
      (self.sensorGeographicMapCellPositionList.add currentGeographicMapCellPosition)
      (setv sensorRange (if (and (<= (setx _jw (* self.weaponRange UnitLayer.SENSOR_RANGE_MULTIPLIER)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
      (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
      (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
      (setv totalCells (java_divide (java_divide sensorRange (tiledLayer.getCellHeight)) 2))
      (setv geographicMapCellPositionFactory (geographicMapInterface.getGeographicMapCellPositionFactory))
      (setv column (currentGeographicMapCellPosition.getColumn))
      (setv row (currentGeographicMapCellPosition.getRow))
      (setv lastColumn (if (and (<= (setx _jw (+ column totalCells)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv lastRow (if (and (<= (setx _jw (+ row totalCells)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (when (> lastColumn (tiledLayer.getColumns))
        (setv lastColumn (tiledLayer.getColumns)))
      (when (> lastRow (tiledLayer.getRows))
        (setv lastRow (tiledLayer.getRows)))
      (setv firstColumn (if (and (<= (setx _jw (- column totalCells)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv firstRow (if (and (<= (setx _jw (- row totalCells)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (when (< firstColumn 0)
        (setv firstColumn 0))
      (when (< firstRow 0)
        (setv firstRow 0))
      (for [index (range (if (and (<= (setx _jw (- lastColumn 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- firstColumn 1) (- 1))]
        (for [index2 (range (if (and (<= (setx _jw (- lastRow 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- firstRow 1) (- 1))]
          (setv geographicMapCellPosition (geographicMapCellPositionFactory.getAt index index2))
          (when (not (self.sensorGeographicMapCellPositionList.contains geographicMapCellPosition))
            (self.sensorGeographicMapCellPositionList.add geographicMapCellPosition)))))
    None)
  (defn getSensorGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.sensorGeographicMapCellPositionList))
  (defn select [self]
    (setv self.pathAnimation self.initPathAnimation)
    (java_super_call (super) "select")
    None)
  (defn deselect [self]
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (setv self.pathAnimation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (java_super_call (super) "deselect")
    None)
  (defn setSelected [self #^ bool selected]
    (import org.allbinary.game.layer.RTSLayer2LogHelper [RTSLayer2LogHelper])
    (import org.allbinary.game.layer.RTSLayer2SelectedLogHelper [RTSLayer2SelectedLogHelper])
    (import org.allbinary.game.layer.RTSLayerLogHelper [RTSLayerLogHelper])
    (import org.allbinary.game.layer.RTSLayerSelectedLogHelper [RTSLayerSelectedLogHelper])
    (java_super_call (super) "setSelected" selected)
    (if selected
      (do
        (when self.debug
          (setv self.rtsLogHelper (RTSLayerSelectedLogHelper.getInstance)))
        (setv self.rtsLayer2LogHelper (RTSLayer2SelectedLogHelper.getInstance)))
      (do
        (when self.debug
          (setv self.rtsLogHelper (RTSLayerLogHelper.getInstance)))
        (setv self.rtsLayer2LogHelper (RTSLayer2LogHelper.getInstance))))
    None)
  (defn setClosestGeographicMapCellHistory [self #^ BasicArrayList pathsList]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.rtsLogHelper.setClosestGeographicMapCellHistory self pathsList)
    (setv closestIndex (- 1))
    (setv shortestDistance 2147483647)
    (setv currentDistance 2147483647)
    (for [index (range (if (and (<= (setx _jw (- (pathsList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv geographicMapCellPositionBasicArrayList (pathsList.get index))
      (setv geographicMapCellPosition (geographicMapCellPositionBasicArrayList.get (if (and (<= (setx _jw (- (geographicMapCellPositionBasicArrayList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (setv currentDistance (self.layerDistanceUtil_pUnitLayer.getDistanceAt self (geographicMapCellPosition.getMidPoint)))
      (when (< currentDistance shortestDistance)
        (setv shortestDistance currentDistance)
        (setv closestIndex index)))
    (when (>= closestIndex 0)
      (setv geographicMapCellPositionBasicArrayList (pathsList.get closestIndex))
      (setv geographicMapCellPosition (geographicMapCellPositionBasicArrayList.get 0))
      (self.teleportTo geographicMapCellPosition))
    None)
  (defn init [self #^ GeographicMapCellHistory geographicMapCellHistory #^ BasicArrayList geographicMapCellPositionBasicArrayList]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (geographicMapCellHistory.trackAll geographicMapCellPositionBasicArrayList)
    None)
  (defn onMovement [self #^ TrackingEvent trackingEvent]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (try
      (setv layerInterface (trackingEvent.getLayerInterface))
      (when (!= (get (layerInterface.getGroupInterface) 0) (get (self.getGroupInterface) 0))
        (. (self.getUnitWaypointBehavior) (getPossibleTargetList) (add layerInterface))
        (layerInterface.onMovementFound (self.getTrackingEvent)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onMovement" e)))
    None)
  (defn onMovementFound [self #^ TrackingEvent trackingEvent]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (setv layerInterface (trackingEvent.getLayerInterface))
    (when (!= (get (layerInterface.getGroupInterface) 0) (get (self.getGroupInterface) 0))
      (. (self.getUnitWaypointBehavior) (getPossibleTargetList) (add layerInterface)))
    None)
  (defn initRangeHack [self]
    (import org.allbinary.animation.vector.AdjustedCircleAnimation [AdjustedCircleAnimation])
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.game.part.weapon.BasicWeaponPart [BasicWeaponPart])
    (setv basicWeaponPart (get (self.getPartInterfaceArray) 0))
    (setv weaponProperties (basicWeaponPart.getWeaponProperties))
    (setv self.weaponRange (weaponProperties.getRange))
    (setv self.initRangeAnimation (AdjustedCircleAnimation.createW self.weaponRange self.weaponRange (self.getWidth) self.basicColorFactory.GREEN))
    (setv sensorRange (if (and (<= (setx _jw (* self.weaponRange UnitLayer.SENSOR_RANGE_MULTIPLIER)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.initSensorRangeAnimation (AdjustedCircleAnimation.createW sensorRange sensorRange (self.getWidth) self.basicColorFactory.RED))
    (. (self.getUnitWaypointBehavior) (initRange self.weaponRange))
    (setattr self.fireTimeHelper "delay" (int (weaponProperties.getReloadTime)))
    None)
  (defn processBuiltTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.ag.weapon.media.audio.ExplosionBasicSound [ExplosionBasicSound])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (if (not (java_predicate (self.getHealthInterface) "isAlive"))
      (if (java_predicate self "isReadyForExplosion")
        (do
          (setv currentFrame (self.destroyAnimationInterface.getFrame))
          (setv size (- (self.destroyAnimationInterface.getSize) 1))
          (if (= currentFrame size)
            (when (not (java_predicate (self.getHealthInterface) "isAlive"))
              (self.setDestroyed True))
            (self.destroyAnimationInterface.nextFrame)))
        (do
          (self.setAnimationInterface self.destroyAnimationInterface)
          (. (SecondaryPlayerQueueFactory.getInstance) (add (ExplosionBasicSound.getInstance)))
          (self.shakeListener.onSmallShakeEvent)
          (self.vibration.vibrate self.duration 0 0)
          (self.setReadyForExplosion True)))
      (java_super_call (super) "processBuiltTick" allBinaryLayerManager))
    (self.captionAnimationHelper.tick)
    (. (self.getUnitWaypointBehavior) (processTick allBinaryLayerManager))
    None)
  (defn teleportTo [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv point (geographicMapCellPosition.getMidPoint))
    (self.setPosition (- (point.getX) (self.getHalfWidth)) (- (point.getY) (self.getHalfHeight)) self.z)
    None)
  (defn getCurrentGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap [RaceTrackGeographicMap])
    (setv geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv geographicMapCellPosition (geographicMapInterface.getCellPositionAtXY (+ self.x (self.getHalfWidth)) (+ self.y (self.getHalfHeight))))
    (setv raceTrackGeographicMap geographicMapInterface)
    (when (not (raceTrackGeographicMap.isValid geographicMapCellPosition))
      (raise (Exception (+ "Position is not really on the map: " (java_str geographicMapCellPosition)))))
    (return geographicMapCellPosition))
  (defn fire [self #^ AllBinaryLayerManager layerManager #^ GameKeyEvent gameKeyEvent]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (if (java_predicate self.fireTimeHelper "isTimeTNT")
      (self.fireAll layerManager)
      (self.reload))
    None)
  (defn left [self]
    (self.initResourceAnimation.previousRotation)
    (self.decalAnimation.previousRotation)
    (self.rotationAnimationInterfaceP.previousRotation)
    None)
  (defn right [self]
    (self.initResourceAnimation.nextRotation)
    (self.decalAnimation.nextRotation)
    (self.rotationAnimationInterfaceP.nextRotation)
    None)
  (defn down [self]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (setv velocityProperties (. (self.getVehicleProperties) (getVelocityProperties)))
    (when (not (java_predicate velocityProperties "isOverXYMaxForwardVelocity"))
      (self.accelerate self.decelerationBasicDecimal))
    None)
  (defn up [self]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (setv velocityProperties (. (self.getVehicleProperties) (getVelocityProperties)))
    (when (not (java_predicate velocityProperties "isOverXYMaxForwardVelocity"))
      (self.accelerate self.accelerationBasicDecimal))
    None)
  (defn initInputProcessors [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.layer.special.SpecialDownGameInputProcessor [SpecialDownGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialFireGameInputProcessor [SpecialFireGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialLeftGameInputProcessor [SpecialLeftGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialRightGameInputProcessor [SpecialRightGameInputProcessor])
    (import org.allbinary.game.layer.special.SpecialUpGameInputProcessor [SpecialUpGameInputProcessor])
    (self.inputProcessorArray.__setitem__ Canvas.RIGHT (SpecialRightGameInputProcessor self))
    (self.inputProcessorArray.__setitem__ Canvas.LEFT (SpecialLeftGameInputProcessor self))
    (self.inputProcessorArray.__setitem__ Canvas.KEY_NUM0 (SpecialFireGameInputProcessor self))
    (setv (get self.inputProcessorArray Canvas.KEY_POUND) (get self.inputProcessorArray Canvas.KEY_NUM0))
    (self.inputProcessorArray.__setitem__ Canvas.DOWN (SpecialDownGameInputProcessor self))
    (self.inputProcessorArray.__setitem__ Canvas.UP (SpecialUpGameInputProcessor self))
    (java_super_call (super) "initInputProcessors")
    None)
  (defn processInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.game.input.event.GameKeyEvent [GameKeyEvent])
    (import org.allbinary.game.input.event.GameKeyEventUtil [GameKeyEventUtil])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (self.getGameKeyEventList))
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv anyType (list_.get index))
      (setv key (GameKeyEventUtil.getKey anyType))
      (. (get self.inputProcessorArray key) (processEvent layerManager GameKeyEvent.NONE)))
    (list_.clear)
    (self.groundFriction)
    (self.move)
    None)
  (defn accelerate [self #^ BasicDecimal accelerate]
    (import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
    (. (self.getVehicleProperties) (getVelocityProperties) (addVelocityi (accelerate.getUnscaled) (int (. (self.rotationAnimationInterfaceP.getAngleInfoP) (getAngle))) 90))
    None)
  (defn fireAll [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.game.part.weapon.SalvoInterface [SalvoInterface])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (setv angleInfo (self.rotationAnimationInterfaceP.getAngleInfoP))
    (setv angle (int (+ (angleInfo.getAngle) self.slightAngle)))
    (self.hashtable.put (. (SmallIntegerSingletonFactory.getInstance) (getAt 1)) (. (SmallIntegerSingletonFactory.getInstance) (getAt (int (. (AngleFactory.getInstance) (getAt angle) (getValue))))))
    (setv salvoInterface (get (self.getPartInterfaceArray) 0))
    (salvoInterface.process layerManager (- (% (+ (int angle) 32768) 65536) 32768) (- (% (+ (int 90) 32768) 65536) 32768))
    None)
  (defn downgrade [self]
    (when (> (self.getLevel) 1)
      (java_super_call (super) "downgrade"))
    None)
  (defn upgrade [self]
    (java_super_call (super) "upgrade")
    (self.initRangeHack)
    None)
  (defn groundFriction [self]
    (import org.allbinary.game.layer.VehicleFrictionProperties [VehicleFrictionProperties])
    (setv vehicleFrictionProperties (. (self.getVehicleProperties) (getVehicleFrictionProperties)))
    (. (self.getVehicleProperties) (getVehicleFrictionProperties) (friction (. (self.getVehicleProperties) (getVelocityProperties)) (vehicleFrictionProperties.getTireFrictionNominator)))
    None)
  (defn trackTo [self #^ str reason]
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv waypointBehaviorBase self.waypointBehaviorBase)
    (setv nextUnvisitedPathGeographicMapCellPosition (waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition))
    (setv point (nextUnvisitedPathGeographicMapCellPosition.getMidPoint))
    (setv dx (- (+ (self.getXP) (self.getHalfWidth)) (point.getX)))
    (setv dy (- (+ (self.getYP) (self.getHalfHeight)) (point.getY)))
    (self.rtsLogHelper.trackTo self nextUnvisitedPathGeographicMapCellPosition dx dy reason)
    (self.trackToDXY dx dy)
    None)
  (defn trackToDXY [self #^ int dx #^ int dy]
    (setv angleOfTarget 0)
    (self.trackToDXYTargetAngle dx dy angleOfTarget)
    None)
  (defn turnTo [self #^ int dx #^ int dy #^ int targetAngle]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.game.layer.SensorActionFactory [SensorActionFactory])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.math.AngleInfo [AngleInfo])
    (import org.allbinary.math.FrameUtil [FrameUtil])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv waypointBehaviorBase self.waypointBehaviorBase)
    (setv nextUnvisitedPathGeographicMapCellPosition (waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition))
    (setv evading False)
    (when (is (. (self.getUnitWaypointBehavior) (getSensorAction)) (. (SensorActionFactory.getInstance) EVADE))
      (self.rtsLogHelper.evade self)
      (setv evading True)
      (setv targetAngle (if (<= targetAngle 2147483467) (+ targetAngle 180) (- targetAngle 4294967116))))
    (setv angleInfo (self.rotationAnimationInterfaceP.getAngleInfoP))
    (setv angle (. (FrameUtil.getInstance) (adjustAngleToFrameAngle (- (angleInfo.getAngle) 270))))
    (self.rtsLogHelper.turnTo self dx dy angleInfo angle self.movementAngle evading targetAngle)
    (setv gameKeyEventFactory (GameKeyEventFactory.getInstance))
    (cond
      (and (= dx 0) (= dy 0))
        (do
          (self.rtsLogHelper.doneMoving self)
          (return True))
      (= (int (self.movementAngle.getValue)) angle)
        (do
          (when (and (> dx 0) (is self.movementAngle self.angleFactory.LEFT))
            (self.rtsLogHelper.movingLeft self)
            (return False))
          (when (and (< dx 0) (is self.movementAngle self.angleFactory.RIGHT))
            (self.rtsLogHelper.movingRight self)
            (return False))
          (when (and (> dy 0) (is self.movementAngle self.angleFactory.UP))
            (self.rtsLogHelper.movingUp self)
            (return False))
          (when (and (< dy 0) (is self.movementAngle self.angleFactory.DOWN))
            (self.rtsLogHelper.movingDown self)
            (return False))
          (self.rtsLogHelper.currentMoveEnded self)
          (cond
            (or (is self.movementAngle self.angleFactory.LEFT) (is self.movementAngle self.angleFactory.RIGHT))
              (self.handleDeltalY dx dy)
            (or (is self.movementAngle self.angleFactory.UP) (is self.movementAngle self.angleFactory.DOWN))
              (self.handleDeltalX dx dy))
          (return True))
      True
        (do
          (if (is-not nextUnvisitedPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
            (do
              (when (is-not self.steeringInsideGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition)
                (cond
                  (and (> (if (= dx (- 2147483648)) dx (abs dx)) (if (= dy (- 2147483648)) dy (abs dy))) (!= dy 0))
                    (self.handleDeltalY dx dy)
                  (!= dx 0)
                    (self.handleDeltalX dx dy)
                  True
                    (self.handleDeltalY dx dy)))
              (setv deltaAngle2 (- (self.movementAngle.getValue) angle))
              (if (> deltaAngle2 0)
                (do
                  (self.rtsLogHelper.rotateRight self)
                  (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.RIGHT))))
                (do
                  (self.rtsLogHelper.rotateLeft self)
                  (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.LEFT)))))
              (return True))
            (self.rtsLogHelper.noRotation self))
          (return False)))
    None)
  (defn handleDeltalX [self #^ int dx #^ int dy]
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv waypointBehaviorBase self.waypointBehaviorBase)
    (setv nextUnvisitedPathGeographicMapCellPosition (waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition))
    (if (> dx 0)
      (do
        (setv self.movementAngle self.angleFactory.LEFT)
        (setv self.steeringInsideGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition))
      (do
        (setv self.movementAngle self.angleFactory.RIGHT)
        (setv self.steeringInsideGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition)))
    (self.rtsLogHelper.handle self self.movementAngle)
    None)
  (defn handleDeltalY [self #^ int dx #^ int dy]
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv waypointBehaviorBase self.waypointBehaviorBase)
    (setv nextUnvisitedPathGeographicMapCellPosition (waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition))
    (if (> dy 0)
      (do
        (setv self.movementAngle self.angleFactory.UP)
        (setv self.steeringInsideGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition))
      (do
        (setv self.movementAngle self.angleFactory.DOWN)
        (setv self.steeringInsideGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition)))
    (self.rtsLogHelper.handle self self.movementAngle)
    None)
  (defn trackToDXYTargetAngle [self #^ int dx #^ int dy #^ int targetAngle]
    (import org.allbinary.game.layer.SteeringVisitor [SteeringVisitor])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (. (self.getUnitWaypointBehavior) (getSteeringVisitorList)))
    (cond
      (> (list_.size) 0)
        (do
          (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
            (setv steeringVisitor (list_.get index))
            (setv anyType (steeringVisitor.visit self))
            (when (is anyType None)
              (list_.removeAt index)))
          (self.fireOrMove))
      (not (self.turnTo dx dy targetAngle))
        (self.fireOrMove))
    None)
  (defn fireOrMove [self]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.game.input.event.GameKeyEventFactory [GameKeyEventFactory])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv gameKeyEventFactory (GameKeyEventFactory.getInstance))
    (if (. (self.getUnitWaypointBehavior) (needToMove))
      (do
        (self.rtsLayer2LogHelper.steeringUp self)
        (when (and self.showMoreCaptionStates (not (java_predicate self.captionAnimationHelper "isShowing")))
          (self.captionAnimationHelper.update UnitLayer.MOVE self.basicColorFactory.GREEN))
        (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.UP))))
      (do
        (self.captionAnimationHelper.update (. (CommonPhoneStrings.getInstance) FIRE) self.basicColorFactory.RED)
        (self.rtsLayer2LogHelper.steeringFireOrStop self)
        (self.allStop)
        (. (self.getGameKeyEventList) (add (gameKeyEventFactory.getInstanceForKey self Canvas.KEY_NUM0)))
        (. (TrackingEventHandler.getInstance) (fireEvent (self.getTrackingEvent)))))
    None)
  (defn move [self]
    (import org.allbinary.game.layer.AllBinaryTiledLayer [AllBinaryTiledLayer])
    (import org.allbinary.game.layer.TiledLayerUtil [TiledLayerUtil])
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (import org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory [DropCellPositionHistory])
    (try
      (setv velocityProperties (. (self.getVehicleProperties) (getVelocityProperties)))
      (setv velocityXScaled (int (. (velocityProperties.getVelocityXBasicDecimalP) (getScaled))))
      (setv velocityYScaled (int (. (velocityProperties.getVelocityYBasicDecimalP) (getScaled))))
      (. (self.getUnitWaypointBehavior) (move))
      (when (or (!= velocityXScaled 0) (!= velocityYScaled 0))
        (. (self.getUnitWaypointBehavior) (setMoving True))
        (setv geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
        (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
        (self.layerPartialCellPositionsUtil.getAllDXY geographicMapInterface self (if (and (<= (setx _jw velocityXScaled) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw velocityYScaled) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (UnitLayer.getPartialpositionlist))
        (setv cellPosition (. (DropCellPositionHistory.getInstance) (getCellPositionWithDrop (UnitLayer.getPartialpositionlist))))
        (if (is cellPosition self.cellPositionFactory.NONE)
          (do
            (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
            (setv tiledLayerUtil (TiledLayerUtil.getInstance))
            (setv x (if (and (<= (setx _jw (+ self.x (if (and (<= (setx _jw velocityXScaled) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (setv y (if (and (<= (setx _jw (+ self.y (if (and (<= (setx _jw velocityYScaled) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (setv x (tiledLayerUtil.keepOnMapX tiledLayer x (self.getWidth)))
            (setv y (tiledLayerUtil.keepOnMapY tiledLayer y (self.getHeight)))
            (self.setPosition x y self.z))
          (do
            (setv allbinaryLayer (. (DropCellPositionHistory.getInstance) (getLayerInterface cellPosition)))
            (. (self.getUnitWaypointBehavior) (setMovingFromStopped False))
            (. (self.getUnitWaypointBehavior) (addBuildingChase allbinaryLayer cellPosition)))))
      (if (java_predicate (self.getUnitWaypointBehavior) "isMoving")
        (. (TrackingEventHandler.getInstance) (fireEvent (self.getTrackingEvent)))
        (. (self.getUnitWaypointBehavior) (setMovingFromStopped False)))
      (when (and (java_predicate (self.getUnitWaypointBehavior) "isMovingFromStopped") (java_predicate self "isVisible"))
        (. (SecondaryPlayerQueueFactory.getInstance) (add self.moveSoundInterface)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "move" e)))
    None)
  (defn allStop [self]
    (import org.allbinary.game.physics.velocity.VelocityProperties [VelocityProperties])
    (setv velocityProperties (. (self.getVehicleProperties) (getVelocityProperties)))
    (. (velocityProperties.getVelocityXBasicDecimalP) (setint 0))
    (. (velocityProperties.getVelocityYBasicDecimalP) (setint 0))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (when (java_predicate self "isVisible")
      (java_super_call (super) "paint" graphics)
      (setv viewPosition (self.getViewPosition))
      (setv viewX (viewPosition.getX))
      (setv viewY (viewPosition.getY))
      (self.decalAnimation.paintXY graphics viewX viewY)
      (self.rangeAnimation.paintXY graphics viewX viewY)
      (self.sensorRangeAnimation.paintXY graphics viewX viewY)
      (self.damageFloatersPaintableInterface.paint graphics)
      (self.healthBar.paint graphics)
      (self.captionAnimationHelper.paintXY graphics viewX viewY)
      (self.pathAnimation.paintXY graphics viewX viewY)
      (self.resourceAnimation.paintXY graphics viewX viewY))
    None)
  (defn onBuildingEvent [self #^ RTSLayerEvent event]
    (import org.allbinary.game.layer.RTSLayerEvent [RTSLayerEvent])
    (import org.allbinary.game.layer.building.BuildingLayer [BuildingLayer])
    (setv buildingLayer (event.getRtsLayer))
    (. (self.getUnitWaypointBehavior) (moveAwayFromBuilding buildingLayer))
    None)
  (defn getVehicleProperties [self]
    (import org.allbinary.game.layer.VehicleProperties [VehicleProperties])
    (return self.vehicleProperties))
  (defn damage [self #^ int damage #^ int damageType]
    (java_super_call (super) "damage" damage damageType)
    (self.damageFloaters.add damage)
    (when (> damage 0)
      (. (self.getHealthInterface) (damage damage)))
    None)
  (defn getDamage [self #^ int damageType]
    (return 0))
  (defn setDestroyed [self #^ bool destroyed]
    (import org.allbinary.ag.weapon.media.audio.ExplosionBasicSound [ExplosionBasicSound])
    (import org.allbinary.game.layer.building.event.BuildingEventHandler [BuildingEventHandler])
    (import org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory [WaypointEventHandlerFactory])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (import org.allbinary.media.audio.SecondaryPlayerQueueFactory [SecondaryPlayerQueueFactory])
    (self.logUtil.putF self.commonStrings.START self "setDestroyed")
    (java_super_call (super) "setDestroyed" destroyed)
    (when (java_predicate self "isDestroyed")
      (. (WaypointEventHandlerFactory.getInstance (get (self.getGroupInterface) 0)) (removeListener (self.getUnitWaypointBehavior)))
      (. (TrackingEventHandler.getInstance) (removeListener self))
      (. (BuildingEventHandler.getInstance) (removeListener self))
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
  (defn getLoad [self]
    (return self.resourceLoad))
  (defn clearResourceAnimation [self]
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.animation.NullIndexedAnimationFactory [NullIndexedAnimationFactory])
    (setv self.resourceAnimation (. (NullIndexedAnimationFactory.getFactoryInstance) (getInstance 0)))
    None)
  (defn setLoad [self #^ int resource]
    (if (> resource 0)
      (setv self.resourceAnimation self.initResourceAnimation)
      (self.clearResourceAnimation))
    (setv self.resourceLoad resource)
    None)
  (defn addLoad [self #^ int resource]
    (setv self.resourceLoad (if (and (<= (setx _jw (+ self.resourceLoad resource)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    None)
  (defn handleCost [self #^ PathFindingLayerInterface ownerLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory [CapitalEventHandlerFactory])
    (when (> (self.getLoad) 0)
      (self.CAPITAL_EVENT.setValue (self.getLoad))
      (. (CapitalEventHandlerFactory.getInstance (get (ownerLayer.getGroupInterface) 0)) (fireEvent self.CAPITAL_EVENT))
      (self.setLoad 0))
    None)
  (defn createHudPaintable [self]
    (import org.allbinary.game.layer.RTSLayerHudPaintable [RTSLayerHudPaintable])
    (import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
    (setv rtsLayerHudPaintable (RTSLayerHudPaintable.getInstance))
    (rtsLayerHudPaintable.setBasicColorP (self.allBinaryGameLayerManagerP.getForegroundBasicColor))
    (rtsLayerHudPaintable.setRtsLayer self)
    (return rtsLayerHudPaintable))
  (defn getHudPaintable [self]
    (import org.allbinary.game.layer.RTSLayerHudPaintable [RTSLayerHudPaintable])
    (import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
    (setv rtsLayerHudPaintable (RTSLayerHudPaintable.getInstance))
    (return rtsLayerHudPaintable))
  (defn getType [self]
    (return 1))
  (defn [staticmethod] getStaticType []
    (return 1))
  (defn getUnitWaypointBehavior [self]
    (return (self.getWaypointBehavior)))
  (defn getTrackingEvent [self]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (return self.trackingEvent))
  (defn getCaptionAnimationHelper [self]
    (import org.allbinary.animation.caption.CaptionAnimationHelperBase [CaptionAnimationHelperBase])
    (return self.captionAnimationHelper))
  (defn isSelfUpgradeable [self]
    (return False))
  (defn getMaxResourceLoad [self]
    (return self.maxResourceLoad))
  (defn [staticmethod] getPartialpositionlist []
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return UnitLayer.partialPositionList)))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.ag.weapon.media.audio.ExplosionBasicSound import ExplosionBasicSound
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.animation.NullIndexedAnimationFactory import NullIndexedAnimationFactory
; from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
; from org.allbinary.animation.RotationAnimation import RotationAnimation
; from org.allbinary.animation.caption.CaptionAnimationHelper import CaptionAnimationHelper
; from org.allbinary.animation.caption.CaptionAnimationHelperBase import CaptionAnimationHelperBase
; from org.allbinary.animation.vector.AdjustedCircleAnimation import AdjustedCircleAnimation
; from org.allbinary.direction.Direction import Direction
; from org.allbinary.game.combat.damage.DamageFloaters import DamageFloaters
; from org.allbinary.game.combat.damage.PtsDamageFloaters import PtsDamageFloaters
; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.GameFeatureFactory import GameFeatureFactory
; from org.allbinary.game.graphics.hud.BasicHudFactory import BasicHudFactory
; from org.allbinary.game.health.Health import Health
; from org.allbinary.game.health.HealthBar import HealthBar
; from org.allbinary.game.health.HealthBarTwodAnimation import HealthBarTwodAnimation
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.identification.GroupCommonFactory import GroupCommonFactory
; from org.allbinary.game.input.event.GameKeyEvent import GameKeyEvent
; from org.allbinary.game.input.event.GameKeyEventFactory import GameKeyEventFactory
; from org.allbinary.game.input.event.GameKeyEventUtil import GameKeyEventUtil
; from org.allbinary.game.input.form.VisibleCellPositionsSingleton import VisibleCellPositionsSingleton
; from org.allbinary.game.input.form.WaypointRTSFormInput import WaypointRTSFormInput
; from org.allbinary.game.layer.AdvancedRTSProperties import AdvancedRTSProperties
; from org.allbinary.game.layer.AllBinaryGameLayerManager import AllBinaryGameLayerManager
; from org.allbinary.game.layer.AllBinaryTiledLayer import AllBinaryTiledLayer
; from org.allbinary.game.layer.LayerCaptionResources import LayerCaptionResources
; from org.allbinary.game.layer.LinePathRelativeAnimation import LinePathRelativeAnimation
; from org.allbinary.game.layer.PathAnimation import PathAnimation
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.RTSLayer2LogHelper import RTSLayer2LogHelper
; from org.allbinary.game.layer.RTSLayer2SelectedLogHelper import RTSLayer2SelectedLogHelper
; from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
; from org.allbinary.game.layer.RTSLayerHudPaintable import RTSLayerHudPaintable
; from org.allbinary.game.layer.RTSLayerLogHelper import RTSLayerLogHelper
; from org.allbinary.game.layer.RTSLayerSelectedLogHelper import RTSLayerSelectedLogHelper
; from org.allbinary.game.layer.RTSPlayerLayerInterface import RTSPlayerLayerInterface
; from org.allbinary.game.layer.SelectionHudPaintable import SelectionHudPaintable
; from org.allbinary.game.layer.SensorActionFactory import SensorActionFactory
; from org.allbinary.game.layer.SteeringVisitor import SteeringVisitor
; from org.allbinary.game.layer.TiledLayerUtil import TiledLayerUtil
; from org.allbinary.game.layer.VehicleFrictionProperties import VehicleFrictionProperties
; from org.allbinary.game.layer.VehicleProperties import VehicleProperties
; from org.allbinary.game.layer.WaypointBehaviorBase import WaypointBehaviorBase
; from org.allbinary.game.layer.building.BuildingLayer import BuildingLayer
; from org.allbinary.game.layer.building.event.BuildingEventHandler import BuildingEventHandler
; from org.allbinary.game.layer.capital.event.CapitalEvent import CapitalEvent
; from org.allbinary.game.layer.capital.event.CapitalEventHandlerFactory import CapitalEventHandlerFactory
; from org.allbinary.game.layer.geographic.map.LayerPartialCellPositionsUtil import LayerPartialCellPositionsUtil
; from org.allbinary.game.layer.special.SpecialDownGameInputProcessor import SpecialDownGameInputProcessor
; from org.allbinary.game.layer.special.SpecialFireGameInputProcessor import SpecialFireGameInputProcessor
; from org.allbinary.game.layer.special.SpecialLeftGameInputProcessor import SpecialLeftGameInputProcessor
; from org.allbinary.game.layer.special.SpecialRightGameInputProcessor import SpecialRightGameInputProcessor
; from org.allbinary.game.layer.special.SpecialUpGameInputProcessor import SpecialUpGameInputProcessor
; from org.allbinary.game.layer.waypoint.MultipassNoCacheWaypoint import MultipassNoCacheWaypoint
; from org.allbinary.game.layer.waypoint.NoCacheWaypoint import NoCacheWaypoint
; from org.allbinary.game.layer.waypoint.WaypointBase import WaypointBase
; from org.allbinary.game.layer.waypoint.event.WaypointEventHandlerFactory import WaypointEventHandlerFactory
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.game.part.weapon.BasicWeaponPart import BasicWeaponPart
; from org.allbinary.game.part.weapon.SalvoInterface import SalvoInterface
; from org.allbinary.game.physics.velocity.VelocityProperties import VelocityProperties
; from org.allbinary.game.tracking.TrackingEvent import TrackingEvent
; from org.allbinary.game.tracking.TrackingEventHandler import TrackingEventHandler
; from org.allbinary.graphics.CellPositionFactory import CellPositionFactory
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.layer.Layer import Layer
; from org.allbinary.layer.LayerInterfaceFactoryInterface import LayerInterfaceFactoryInterface
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.math.BasicDecimal import BasicDecimal
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.math.AngleInfo import AngleInfo
; from org.allbinary.math.FrameUtil import FrameUtil
; from org.allbinary.math.LayerDistanceUtil import LayerDistanceUtil
; from org.allbinary.math.NamedAngle import NamedAngle
; from org.allbinary.media.audio.AttackSound import AttackSound
; from org.allbinary.media.audio.SecondaryPlayerQueueFactory import SecondaryPlayerQueueFactory
; from org.allbinary.media.audio.Sound import Sound
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.media.graphics.geography.map.BasicGeographicMapCellPositionFactory import BasicGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.media.graphics.geography.map.drop.DropCellPositionHistory import DropCellPositionHistory
; from org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGeographicMap import RaceTrackGeographicMap
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListS import BasicArrayListS
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
(defn _UnitLayer_partialPositionList []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListS [BasicArrayListS])
  (return (BasicArrayListS 4)))

(lazy_static UnitLayer "partialPositionList" _UnitLayer_partialPositionList)

