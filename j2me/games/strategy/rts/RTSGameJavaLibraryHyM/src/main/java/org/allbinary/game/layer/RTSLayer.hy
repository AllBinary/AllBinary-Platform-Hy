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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer [MultiPlayerGameLayer])
(import org.allbinary.game.input.GameInputInterface [GameInputInterface])
(import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
(import org.allbinary.game.tick.TickableInterface [TickableInterface])
(import org.allbinary.game.layer.RTSInterface [RTSInterface])
(import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
(defclass [java_inherited_overloads] RTSLayer [#* (java_bases MultiPlayerGameLayer TickableInterface GameInputInterface GameKeyEventSourceInterface RTSInterface PathFindingLayerInterface)]
  (setv #^ int id 0)
  (setv #^ int MAIN_INDEX 0)
  (setv #^ int SECONDARY_INDEX 1)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "debug" False))
    (. (vars self) (setdefault "showMoreCaptionStates" False))
    (. (vars self) (setdefault "inputProcessorArray" None))
    (. (vars self) (setdefault "rtsLayer2LogHelper" None))
    (. (vars self) (setdefault "waypointLogHelperP" None))
    (. (vars self) (setdefault "waypoint2LogHelperP" None))
    (. (vars self) (setdefault "waypointRunnableLogHelperP" None))
    (. (vars self) (setdefault "rtsFormInput" None))
    (. (vars self) (setdefault "verticleBuildAnimationInterface" None))
    (. (vars self) (setdefault "rangeAnimation" None))
    (. (vars self) (setdefault "initRangeAnimation" None))
    (. (vars self) (setdefault "sensorRangeAnimation" None))
    (. (vars self) (setdefault "initSensorRangeAnimation" None))
    (. (vars self) (setdefault "baseAnimationInterface" None))
    (. (vars self) (setdefault "buildFrameTimeHelper" None))
    (. (vars self) (setdefault "buildAnimationInterface" None))
    (. (vars self) (setdefault "animationInterface" None))
    (. (vars self) (setdefault "initAnimationInterface" None))
    (. (vars self) (setdefault "indexedButShouldBeRotationAnimationInterface" None))
    (. (vars self) (setdefault "emptyAnimationInterface" None))
    (. (vars self) (setdefault "destroyAnimationInterface" None))
    (. (vars self) (setdefault "fireTimeHelper" None))
    (. (vars self) (setdefault "rootName" None))
    (. (vars self) (setdefault "hashtable" None))
    (. (vars self) (setdefault "BUILD_VALUE" 0))
    (. (vars self) (setdefault "geographicMapCellPositionAreaBase" None))
    (. (vars self) (setdefault "healthInterface" None))
    (. (vars self) (setdefault "level" 0))
    (. (vars self) (setdefault "maxLevel" 0))
    (. (vars self) (setdefault "hackVerticleBuild" 0))
    (. (vars self) (setdefault "slightAngle" 0))
    (. (vars self) (setdefault "percentCompleteP" 0))
    (. (vars self) (setdefault "destroyed" False))
    (. (vars self) (setdefault "selected" False))
    (. (vars self) (setdefault "rtsLayerUtil" None))
    (. (vars self) (setdefault "layerDistanceUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.input.GameInputProcessor [GameInputProcessor])
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.game.layer.waypoint.Waypoint2LogHelper [Waypoint2LogHelper])
    (import org.allbinary.game.layer.waypoint.WaypointLogHelper [WaypointLogHelper])
    (import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper [WaypointRunnableLogHelper])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.math.LayerDistanceUtil [LayerDistanceUtil])
    (setv self.debug True)
    (setv self.showMoreCaptionStates self.debug)
    (setv self.inputProcessorArray (* [None] (. (InputFactory.getInstance) MAX)))
    (setv self.rtsLayer2LogHelper (RTSLayer2LogHelper.getInstance))
    (setv self.waypointLogHelperP (WaypointLogHelper.getInstance))
    (setv self.waypoint2LogHelperP (Waypoint2LogHelper.getInstance))
    (setv self.waypointRunnableLogHelperP (WaypointRunnableLogHelper.getInstance))
    (when (not-in "rtsFormInput" (vars self))
      (setv self.rtsFormInput None))
    (when (not-in "verticleBuildAnimationInterface" (vars self))
      (setv self.verticleBuildAnimationInterface None))
    (when (not-in "rangeAnimation" (vars self))
      (setv self.rangeAnimation None))
    (when (not-in "initRangeAnimation" (vars self))
      (setv self.initRangeAnimation None))
    (when (not-in "sensorRangeAnimation" (vars self))
      (setv self.sensorRangeAnimation None))
    (when (not-in "initSensorRangeAnimation" (vars self))
      (setv self.initSensorRangeAnimation None))
    (when (not-in "baseAnimationInterface" (vars self))
      (setv self.baseAnimationInterface None))
    (setv self.buildFrameTimeHelper (TimeDelayHelper 50))
    (when (not-in "buildAnimationInterface" (vars self))
      (setv self.buildAnimationInterface None))
    (when (not-in "animationInterface" (vars self))
      (setv self.animationInterface None))
    (when (not-in "initAnimationInterface" (vars self))
      (setv self.initAnimationInterface None))
    (when (not-in "indexedButShouldBeRotationAnimationInterface" (vars self))
      (setv self.indexedButShouldBeRotationAnimationInterface None))
    (when (not-in "emptyAnimationInterface" (vars self))
      (setv self.emptyAnimationInterface None))
    (when (not-in "destroyAnimationInterface" (vars self))
      (setv self.destroyAnimationInterface None))
    (setv self.fireTimeHelper (TimeDelayHelper 700))
    (when (not-in "rootName" (vars self))
      (setv self.rootName None))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv self.BUILD_VALUE 63)
    (when (not-in "geographicMapCellPositionAreaBase" (vars self))
      (setv self.geographicMapCellPositionAreaBase None))
    (setv self.healthInterface Health.NULL_HEALTH)
    (setv self.level 1)
    (setv self.maxLevel 1)
    (setv self.hackVerticleBuild self.BUILD_VALUE)
    (setv self.slightAngle 0)
    (when (not-in "percentCompleteP" (vars self))
      (setv self.percentCompleteP 0))
    (setv self.destroyed False)
    (setv self.selected False)
    (setv self.rtsLayerUtil (RTSLayerUtil.getInstance))
    (setv self.layerDistanceUtil (LayerDistanceUtil.getInstance))
    None)
  (defn [staticmethod] createSimulatedInstance [#^ RemoteInfo remoteInfo]
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.animation.NullIndexedAnimationFactory [NullIndexedAnimationFactory])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.identification.GroupFactory [GroupFactory])
    (import org.allbinary.game.input.form.NullRTSFormInputFactory [NullRTSFormInputFactory])
    (import org.allbinary.game.view.TileLayerPositionIntoViewPosition [TileLayerPositionIntoViewPosition])
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv nullAnimationInterfaceFactoryInterface (NullAnimationFactory.getFactoryInstance))
    (setv nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance))
    (return (RTSLayer RemoteInfo.REMOTE_INFO (. (GroupFactory.getInstance) NULL_GROUP_ARRAY) (. (StringUtil.getInstance) EMPTY_STRING) (. (StringUtil.getInstance) EMPTY_STRING) Health.NULL_HEALTH (NullRTSFormInputFactory.getInstance) nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface (NullIndexedAnimationFactory.getFactoryInstance) RectangleFactory.SINGLETON 0 0 (TileLayerPositionIntoViewPosition))))
  (defn __init__ [self #^ RemoteInfo remoteInfo #^ (get list Group) groupInterface #^ str rootName #^ str name #^ Health healthInterface #^ RTSFormInput rtsFormInput #^ AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface #^ AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface #^ ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface #^ Rectangle rectangle #^ int x #^ int y #^ ViewPositionBase viewPosition]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.GeographicMapCellPositionArea [GeographicMapCellPositionArea])
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.AnimationInterfaceFactoryInterface [AnimationInterfaceFactoryInterface])
    (import org.allbinary.animation.IndexedAnimation [IndexedAnimation])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface [ProceduralAnimationInterfaceFactoryInterface])
    (import org.allbinary.game.health.Health [Health])
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.game.multiplayer.layer.RemoteInfo [RemoteInfo])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (. (super) (__init__ remoteInfo groupInterface name rectangle viewPosition))
    (__class__._init_fields self)
    (self.initInputProcessors)
    (setv self.rootName rootName)
    (setv self.healthInterface healthInterface)
    (setv self.rtsFormInput rtsFormInput)
    (self.setPosition x y self.z)
    (setv self.verticleBuildAnimationInterface (verticleBuildAnimationInterfaceFactoryInterface.getInstance 0))
    (setv self.buildAnimationInterface (buildAnimationInterfaceFactoryInterface.getInstance 0))
    (setv self.baseAnimationInterface (baseAnimationInterfaceFactoryInterface.getInstance 0))
    (setv self.emptyAnimationInterface (emptyAnimationInterfaceFactoryInterface.getInstance 0))
    (setv self.indexedButShouldBeRotationAnimationInterface (animationInterfaceFactoryInterface.getInstance 0))
    (setv self.initAnimationInterface self.indexedButShouldBeRotationAnimationInterface)
    (setv self.destroyAnimationInterface (proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation self.indexedButShouldBeRotationAnimationInterface))
    (setv animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (setv self.rangeAnimation animation)
    (setv self.initRangeAnimation animation)
    (setv self.sensorRangeAnimation animation)
    (setv self.initSensorRangeAnimation animation)
    (setv self.animationInterface self.initAnimationInterface)
    (setv self.geographicMapCellPositionAreaBase (GeographicMapCellPositionArea self))
    None)
  (defn setAllBinaryGameLayerManager [self #^ AllBinaryGameLayerManager allBinaryGameLayerManager]
    (import org.allbinary.game.view.TileLayerPositionIntoViewPosition [TileLayerPositionIntoViewPosition])
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface [GeographicMapCompositeInterface])
    (java_super_call (super) "setAllBinaryGameLayerManager" allBinaryGameLayerManager)
    (setv geographicMapCompositeInterface self.allBinaryGameLayerManagerP)
    (setv geographicMapInterface (get (geographicMapCompositeInterface.getGeographicMapInterface) 0))
    (setv tiledLayer (geographicMapInterface.getAllBinaryTiledLayer))
    (setv viewPosition2 (self.getViewPosition))
    (viewPosition2.setTiledLayer tiledLayer)
    (self.updateWaypointBehavior geographicMapInterface)
    None)
  (defn updateWaypointBehavior [self #^ BasicGeographicMap geographicMapInterface]
    (import org.allbinary.media.graphics.geography.map.BasicGeographicMap [BasicGeographicMap])
    (self.geographicMapCellPositionAreaBase.update geographicMapInterface)
    None)
  (defn construct [self #^ RTSPlayerLayerInterface rtsPlayerLayerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.view.event.ViewPositionEventHandler [ViewPositionEventHandler])
    (. (ViewPositionEventHandler.getInstance) (addListener self))
    (setv self.animationInterface self.buildAnimationInterface)
    (setv self.hackVerticleBuild 0)
    None)
  (defn select [self]
    (setv self.rangeAnimation self.initRangeAnimation)
    (setv self.sensorRangeAnimation self.initSensorRangeAnimation)
    (self.setSelected True)
    None)
  (defn deselect [self]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (setv animation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (setv self.rangeAnimation animation)
    (setv self.sensorRangeAnimation animation)
    (self.setSelected False)
    None)
  (defn setSelected [self #^ bool selected]
    (setv self.selected selected)
    None)
  (defn isSelected [self]
    (return self.selected))
  (defn getPercentComplete [self]
    (return self.percentCompleteP))
  (defn getScrollSelectionForm [self]
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (return (ScrollSelectionForm.getNullScrollSelectionForm)))
  (defn initInputProcessors [self]
    (import org.allbinary.game.input.GameInputProcessorUtil [GameInputProcessorUtil])
    (GameInputProcessorUtil.init self.inputProcessorArray)
    None)
  (defn processBuiltTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (setv self.animationInterface self.indexedButShouldBeRotationAnimationInterface)
    None)
  (defn processTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (try
      (if (java_predicate self "isCompleted")
        (self.processBuiltTick allBinaryLayerManager)
        (self.build))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "processTick" e)))
    None)
  (defn processInput [self #^ AllBinaryLayerManager layerManager]
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    None)
  (defn reload [self]
    None)
  (defn onMovement [self #^ TrackingEvent trackingEvent]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    None)
  (defn onMovementFound [self #^ TrackingEvent trackingEvent]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (java_super_call (super) "paintFirst" graphics)
    (setv viewPosition (self.getViewPosition))
    (setv viewX (viewPosition.getX))
    (setv viewY (viewPosition.getY))
    (. (self.getAnimationInterface) (paintXY graphics viewX viewY))
    None)
  (defn damage [self #^ int damage #^ int damageType]
    None)
  (defn getSourceId [self]
    (return RTSLayer.id))
  (defn downgrade [self]
    (self.rtsLayerUtil.downgrade self)
    None)
  (defn upgrade [self]
    (self.rtsLayerUtil.upgrade self)
    None)
  (defn isCompleted [self]
    (if (< self.hackVerticleBuild self.BUILD_VALUE)
      (return False)
      (return True))
    None)
  (defn build [self]
    (when (java_predicate self.buildFrameTimeHelper "isTimeTNT")
      (setv self.animationInterface self.buildAnimationInterface)
      (self.verticleBuildAnimationInterface.nextFrame)
      (setv self.hackVerticleBuild (if (!= self.hackVerticleBuild 2147483647) (+ self.hackVerticleBuild 1) (- 2147483648))))
    (setv self.percentCompleteP (java_idiv (if (and (<= (setx _jw (* 100 self.hackVerticleBuild)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.BUILD_VALUE))
    (. (self.getHudPaintable) (updateInfo))
    None)
  (defn isSelfUpgradeable [self]
    (return True))
  (defn getCost [self]
    (return (self.rtsLayerUtil.getCost self)))
  (defn getDowngradeCost [self]
    (return (self.rtsLayerUtil.getDowngradeCost self)))
  (defn getUpgradeCost [self]
    (return (self.rtsLayerUtil.getUpgradeCost self)))
  (defn isUpgradeable [self]
    (if (< (self.getLevel) (self.getMaxLevel))
      (return True)
      (return False))
    None)
  (defn isDowngradeable [self]
    (if (> (self.getLevel) 1)
      (return True)
      (return False))
    None)
  (defn getLevel [self]
    (return self.level))
  (defn setLevel [self #^ int level]
    (setv self.level level)
    None)
  (defn getVerticleBuildAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.verticleBuildAnimationInterface))
  (defn getAnimationInterface [self]
    (import org.allbinary.animation.Animation [Animation])
    (return self.animationInterface))
  (defn setAnimationInterface [self #^ Animation animationInterface]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.animationInterface animationInterface)
    None)
  (defn setTarget [self #^ PathFindingLayerInterface targetGameLayer]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv anotherTargetDistance (self.layerDistanceUtil.getDistance self targetGameLayer))
    (setv waypointBehaviorBase (self.getWaypointBehavior))
    (waypointBehaviorBase.setTargetWithDistance targetGameLayer anotherTargetDistance)
    None)
  (defn createHudPaintable [self]
    (raise (RuntimeError)))
  (defn getHudPaintable [self]
    (raise (RuntimeError)))
  (defn getMaxLevel [self]
    (return self.maxLevel))
  (defn setMaxLevel [self #^ int maxLevel]
    (setv self.maxLevel maxLevel)
    None)
  (defn getHealthInterface [self]
    (import org.allbinary.game.health.Health [Health])
    (return self.healthInterface))
  (defn setHealthInterface [self #^ Health healthInterface]
    (import org.allbinary.game.health.Health [Health])
    (setv self.healthInterface healthInterface)
    None)
  (defn getRTSFormInput [self]
    (import org.allbinary.game.input.form.RTSFormInput [RTSFormInput])
    (return self.rtsFormInput))
  (defn isDestroyed [self]
    (return self.destroyed))
  (defn setDestroyed [self #^ bool destroyed]
    (import org.allbinary.game.combat.destroy.DestroyedLayerProcessor [DestroyedLayerProcessor])
    (import org.allbinary.view.event.ViewPositionEventHandler [ViewPositionEventHandler])
    (setv self.destroyed destroyed)
    (when (java_predicate self "isDestroyed")
      (. (DestroyedLayerProcessor.getInstance) (add self))
      (. (ViewPositionEventHandler.getInstance) (removeListener self)))
    None)
  (defn getEndGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (self.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList)))
  (defn getGeographicMapCellPositionArea [self]
    (return self.geographicMapCellPositionAreaBase))
  (defn shouldHandleStartSameAsEnd [self]
    (return True))
  (defn handleCost [self #^ PathFindingLayerInterface ownerLayer]
    None)
  (defn getWaypointBehavior [self]
    (raise (RuntimeError)))
  (defn getParentLayer [self]
    (raise (RuntimeError)))
  (defn getRTSLayer2LogHelper [self]
    (return self.rtsLayer2LogHelper))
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
    (return False))
  (defn getCaptionAnimationHelper [self]
    (import org.allbinary.animation.caption.CaptionAnimationHelperBase [CaptionAnimationHelperBase])
    (raise (RuntimeError)))
  (defn isShowMoreCaptionStates [self]
    (return self.showMoreCaptionStates))
  (defn init [self #^ GeographicMapCellHistory geographicMapCellHistory #^ BasicArrayList geographicMapCellPositionBasicArrayList]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn getCurrentGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getTopLeftGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (raise (RuntimeError)))
  (defn getMoveOutOfBuildAreaPath [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn setClosestGeographicMapCellHistory [self #^ BasicArrayList pathsList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    None)
  (defn teleportTo [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn setLoad [self #^ int resource]
    None)
  (defn getSurroundingGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (RuntimeError)))
  (defn trackTo [self #^ str reason]
    None)
  (defn trackToDXY [self #^ int dx #^ int dy]
    None)
  (defn isWaypointListEmptyOrOnlyTargets [self]
    (return False))
  (defn getTrackingEvent [self]
    (import org.allbinary.game.tracking.TrackingEvent [TrackingEvent])
    (raise (RuntimeError)))
  (defn buildingChase [self #^ AllBinaryLayer allbinaryLayer #^ GeographicMapCellPosition cellPosition]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return False))
  (defn allStop [self]
    None)
  (defn [staticmethod] getMinStaticType []
    (return 1))
  (defn [staticmethod] getMaxStaticType []
    (return 4))
  (defn [staticmethod] isRTSLayer [#^ AllBinaryLayer layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (when (and (>= (layerInterface.getType) (RTSLayer.getMinStaticType)) (<= (layerInterface.getType) (RTSLayer.getMaxStaticType)))
      (return True))
    (return False))
  (defn implmentsTickableInterface [self]
    (return True))
  (defn implmentsGameInputInterface [self]
    (return True))
  (defn getRootName [self]
    (return self.rootName))
  (defn getRotationAnimationInterface [self]
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (return self.indexedButShouldBeRotationAnimationInterface))
  (defn setFrame [self #^ int index]
    (. (self.getRotationAnimationInterface) (setFrame index))
    None)
  (defn setRotationAnimationInterface [self #^ RotationAnimation rotationAnimationInterface]
    (import org.allbinary.animation.RotationAnimation [RotationAnimation])
    (setv self.indexedButShouldBeRotationAnimationInterface rotationAnimationInterface)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.game.input.form.RTSFormInput import RTSFormInput
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.AnimationInterfaceFactoryInterface import AnimationInterfaceFactoryInterface
; from org.allbinary.animation.IndexedAnimation import IndexedAnimation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.animation.NullIndexedAnimationFactory import NullIndexedAnimationFactory
; from org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface import ProceduralAnimationInterfaceFactoryInterface
; from org.allbinary.animation.RotationAnimation import RotationAnimation
; from org.allbinary.animation.caption.CaptionAnimationHelperBase import CaptionAnimationHelperBase
; from org.allbinary.game.combat.destroy.DestroyedLayerProcessor import DestroyedLayerProcessor
; from org.allbinary.game.health.Health import Health
; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.identification.GroupFactory import GroupFactory
; from org.allbinary.game.input.GameInputProcessor import GameInputProcessor
; from org.allbinary.game.input.GameInputProcessorUtil import GameInputProcessorUtil
; from org.allbinary.game.input.InputFactory import InputFactory
; from org.allbinary.game.input.form.NullRTSFormInputFactory import NullRTSFormInputFactory
; from org.allbinary.game.layer.waypoint.Waypoint2LogHelper import Waypoint2LogHelper
; from org.allbinary.game.layer.waypoint.WaypointLogHelper import WaypointLogHelper
; from org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper import WaypointRunnableLogHelper
; from org.allbinary.game.tracking.TrackingEvent import TrackingEvent
; from org.allbinary.game.view.TileLayerPositionIntoViewPosition import TileLayerPositionIntoViewPosition
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.media.graphics.geography.map.BasicGeographicMap import BasicGeographicMap
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.view.event.ViewPositionEventHandler import ViewPositionEventHandler
; from org.allbinary.game.multiplayer.layer.RemoteInfo import RemoteInfo
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.math.LayerDistanceUtil import LayerDistanceUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.GeographicMapCompositeInterface import GeographicMapCompositeInterface
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.view.ViewPositionBase import ViewPositionBase
(import org.allbinary.game.layer.RTSLayer2LogHelper [RTSLayer2LogHelper])
(import org.allbinary.game.layer.RTSLayerUtil [RTSLayerUtil])

