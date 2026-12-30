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
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.SteeringVisitor [SteeringVisitor])
(import org.allbinary.game.layer.unit.UnitWaypointBehavior [UnitWaypointBehavior])
(defclass [java_inherited_overloads] UnitWaypointBehavior2 [UnitWaypointBehavior]
  (setv #^ BasicArrayList runningWaypointPathList None)
  (setv #^ str TARGET_DISTANCE "Target Distance")
  (setv #^ str TARGET_LAYER "Target Layer")
  (defclass [java_inherited_overloads] BuildingSteeringVisitor [SteeringVisitor]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "positionList" None))
      None)
    (defn _init_fields [self]
      (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
      (setv self.positionList (BasicArrayListD))
      None)
    (defn __init__ [self]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      None)
    (defn visit [self #^ object anyType]
      (import org.allbinary.string.CommonStrings [CommonStrings])
      (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
      (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
      (import org.allbinary.logic.NullUtil [NullUtil])
      (import org.allbinary.logic.java.bool.BooleanFactory [BooleanFactory])
      (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
      (setv logUtil (LogUtil.getInstance))
      (try
        (when (> (. (self.getList) (size)) 0)
          (setv allbinaryLayer (. (self.getList) (get 0)))
          (setv cellPosition (. (self.getPositionList) (get 0)))
          (setv clear (self._java_outer.buildingChase allbinaryLayer cellPosition))
          (when clear
            (. (self.getList) (clear))
            (self.positionList.clear)
            (return (. (NullUtil.getInstance) NULL_OBJECT)))
          (return (. (BooleanFactory.getInstance) FALSE)))
        (return (. (NullUtil.getInstance) NULL_OBJECT))
        (except [e Exception]
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION self "visit" e)
          (return (. (NullUtil.getInstance) NULL_OBJECT))))
      None)
    (defn getPositionList [self]
      (import org.allbinary.util.BasicArrayList [BasicArrayList])
      (return self.positionList)))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "unitWaypointStrings_pUnitWaypointBehavior2" None))
    (. (vars self) (setdefault "basicColorFactory" None))
    (. (vars self) (setdefault "layerDistanceUtil" None))
    (. (vars self) (setdefault "pathFindingThreadPool" None))
    (. (vars self) (setdefault "progressTimeDelayHelper" None))
    (. (vars self) (setdefault "wanderPathsList" None))
    (. (vars self) (setdefault "waypointPathRunnable" None))
    (. (vars self) (setdefault "sensorRange" 0))
    (. (vars self) (setdefault "closeRange" 0))
    (. (vars self) (setdefault "nextUnvisitedPathGeographicMapCellPosition" None))
    (. (vars self) (setdefault "afterNextUnvisitedPathGeographicMapCellPosition" None))
    (. (vars self) (setdefault "waitingOnTargetPath" False))
    (. (vars self) (setdefault "waitingOnWaypointPath" False))
    (. (vars self) (setdefault "targetWithoutCachedPathLayerInterface" None))
    (. (vars self) (setdefault "buildingSteeringVisitor" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.math.LayerDistanceUtil [LayerDistanceUtil])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.thread.PathFindingThreadPool [PathFindingThreadPool])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.unitWaypointStrings_pUnitWaypointBehavior2 (UnitWaypointStrings.getInstance))
    (setv self.basicColorFactory (BasicColorFactory.getInstance))
    (setv self.layerDistanceUtil (LayerDistanceUtil.getInstance))
    (setv self.pathFindingThreadPool (PathFindingThreadPool.getInstance))
    (when (not-in "progressTimeDelayHelper" (vars self))
      (setv self.progressTimeDelayHelper None))
    (when (not-in "wanderPathsList" (vars self))
      (setv self.wanderPathsList None))
    (when (not-in "waypointPathRunnable" (vars self))
      (setv self.waypointPathRunnable None))
    (setv self.sensorRange 0)
    (setv self.closeRange 0)
    (setv self.nextUnvisitedPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.afterNextUnvisitedPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (when (not-in "waitingOnTargetPath" (vars self))
      (setv self.waitingOnTargetPath False))
    (when (not-in "waitingOnWaypointPath" (vars self))
      (setv self.waitingOnWaypointPath False))
    (setv self.targetWithoutCachedPathLayerInterface (CollidableDestroyableDamageableLayer.getNullInstance))
    (setv self.buildingSteeringVisitor (java_new_inner self UnitWaypointBehavior2.BuildingSteeringVisitor))
    None)
  (defn __init__ [self #^ UnitLayer ownerAdvancedRTSGameLayer #^ AdvancedRTSGameLayer fakeWaypoint]
    (__class__._java_defaults self)
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.MultipassWaypointPathRunnable [MultipassWaypointPathRunnable])
    (import org.allbinary.game.layer.WaypointPathRunnable [WaypointPathRunnable])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (. (super) (__init__ ownerAdvancedRTSGameLayer fakeWaypoint))
    (__class__._init_fields self)
    (setv self.progressTimeDelayHelper (TimeDelayHelper 5000))
    (setv self.wanderPathsList (BasicArrayListD))
    (setv features (Features.getInstance))
    (setv self.waypointPathRunnable (if (java_predicate J2MEUtil "isHTML") (MultipassWaypointPathRunnable) (WaypointPathRunnable)))
    None)
  (defn initRange [self #^ int weaponRange]
    (java_super_call (super) "initRange" weaponRange)
    (setv self.closeRange weaponRange)
    (setv self.sensorRange (if (and (<= (setx _jw (* weaponRange 4)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange self.associatedAdvancedRTSGameLayer self.closeRange self.sensorRange)
    None)
  (defn getNextUnvisitedPathGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.nextUnvisitedPathGeographicMapCellPosition))
  (defn isRunning [self]
    (if (java_predicate self.waypointPathRunnable "isRunning")
      (return True)
      (return False))
    None)
  (defn processTick [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (when (java_predicate self.waypointPathRunnable "isRunning")
      (if (is-not self.waypointPathsListP UnitWaypointBehavior2.runningWaypointPathList)
        (do
          (self.waypointPathRunnable.setRunning False)
          (cond
            self.waitingOnTargetPath
              (self.setTargetPath)
            self.waitingOnWaypointPath
              (self.setWaypointPath (self.waypointPathRunnable.getTargetLayer))
            True
              (raise (Exception "Should not happen"))))
        (return)))
    (self.processTargetList)
    (if (not (java_predicate self.waypointPathRunnable "isRunning"))
      (self.processWaypoint)
      (return))
    (if (not (java_predicate self.waypointPathRunnable "isRunning"))
      (self.processTargeting)
      (return))
    (if (not (java_predicate self.waypointPathRunnable "isRunning"))
      (self.teleportIfNoProgress)
      (return))
    None)
  (defn onEnemyMovement [self #^ AdvancedRTSGameLayer layerInterface]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (setv anotherTargetDistance (self.layerDistanceUtil.getDistance self.associatedAdvancedRTSGameLayer layerInterface))
    (if (is layerInterface self.currentTargetLayerInterfaceP)
      (self.setCurrentTargetDistance anotherTargetDistance)
      (self.processPossibleTarget layerInterface anotherTargetDistance))
    None)
  (defn processPossibleTarget [self #^ AdvancedRTSGameLayer layerInterface #^ int anotherTargetDistance]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv isShorterThanCurrentTargetDistance (> (self.getCurrentTargetDistance) anotherTargetDistance))
    (setv isCurrentTargetDestroyed (and (is-not self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance)) (java_predicate self.currentTargetLayerInterfaceP "isDestroyed")))
    (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget self.associatedAdvancedRTSGameLayer self layerInterface anotherTargetDistance isShorterThanCurrentTargetDistance isCurrentTargetDestroyed)
    (cond
      (and (java_predicate self "isWaypointListEmptyOrOnlyTargets") (self.isInSensorRange layerInterface anotherTargetDistance) (or isShorterThanCurrentTargetDistance isCurrentTargetDestroyed))
        (do
          (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget self.associatedAdvancedRTSGameLayer self layerInterface anotherTargetDistance)
          (self.setTarget layerInterface anotherTargetDistance))
      (and (self.isCloseRange layerInterface anotherTargetDistance) (or isShorterThanCurrentTargetDistance isCurrentTargetDestroyed))
        (do
          (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser self.associatedAdvancedRTSGameLayer self layerInterface anotherTargetDistance)
          (self.setTarget layerInterface anotherTargetDistance)))
    None)
  (defn teleportIfNoProgress [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (when (or (java_predicate self "isTrackingWaypoint") (java_predicate (self.associatedAdvancedRTSGameLayer.getParentLayer) "isDestroyed"))
      (when (and (java_predicate self.progressTimeDelayHelper "isTimeTNT") (is-not self.nextUnvisitedPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        (self.associatedAdvancedRTSGameLayer.teleportTo self.nextUnvisitedPathGeographicMapCellPosition))
      (when (java_predicate (self.getCompleteTimeDelayHelper) "isTimeTNT")
        (setv geographicMapCellPosition (. (self.currentGeographicMapCellHistoryP.getTracked) (get (- (self.currentGeographicMapCellHistoryP.getSize) 1))))
        (self.associatedAdvancedRTSGameLayer.teleportTo geographicMapCellPosition)))
    None)
  (defn setTarget [self #^ AdvancedRTSGameLayer layerInterface #^ int anotherTargetDistance]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.waypoint.WaypointBase [WaypointBase])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget self.associatedAdvancedRTSGameLayer self layerInterface anotherTargetDistance)
    (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.TARGET (. (BasicColorFactory.getInstance) GREEN)))
    (self.associatedAdvancedRTSGameLayer.setLoad 0)
    (self.setCurrentTargetDistance anotherTargetDistance)
    (self.setCurrentTargetLayerInterface layerInterface)
    (self.setTrackingWaypoint False)
    (self.targetList.clear)
    (when (and (not (self.isCloseRange layerInterface anotherTargetDistance)) (self.canInsertWaypoint 0 self.currentTargetLayerInterfaceP))
      (setv geographicMapCellPosition (self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition))
      (setv pathFindingLayerInterface self.currentTargetLayerInterfaceP)
      (setv waypoint (. (pathFindingLayerInterface.getWaypointBehavior) (getWaypoint)))
      (setv list_ (waypoint.getPathsListFromCacheOnly geographicMapCellPosition))
      (self.setWaypointPathsList list_)
      (cond
        (is self.waypointPathsListP None)
          (setv self.targetWithoutCachedPathLayerInterface self.currentTargetLayerInterfaceP)
        (!= (self.waypointPathsListP.size) 0)
          (self.setTargetPath)))
    None)
  (defn setTargetPath [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (when (is-not self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance))
      (when (java_predicate self.currentTargetLayerInterfaceP "isDestroyed")
        (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath self.associatedAdvancedRTSGameLayer)
        (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.KILL self.basicColorFactory.ORANGE))
        (self.clearTarget)
        (return))
      (when (is self.currentTargetLayerInterfaceP (self.waypointPathRunnable.getTargetLayer))
        (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath self.associatedAdvancedRTSGameLayer self)
        (self.insertWaypoint 0 self.currentTargetLayerInterfaceP)
        (self.setRandomGeographicMapCellHistory self.waypointPathsListP)))
    None)
  (defn setGeographicMapCellHistoryPath [self #^ BasicArrayList geographicMapCellPositionBasicArrayList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (self.setCurrentPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.nextUnvisitedPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (java_super_call (super) "setGeographicMapCellHistoryPath" geographicMapCellPositionBasicArrayList)
    None)
  (defn processWaypoint [self]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv size (self.targetList.size))
    (when (> size 0)
      (setv targetLayer (self.targetList.get 0))
      (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint self.associatedAdvancedRTSGameLayer self targetLayer size)
      (if (java_predicate targetLayer "isDestroyed")
        (do
          (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED_SHORT self.basicColorFactory.YELLOW))
          (self.removeWaypoint targetLayer self.unitWaypointStrings_pUnitWaypointBehavior2.WAYPOINT_DESTROYED))
        (do
          (setv geographicMapCellPosition (self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition))
          (cond
            (java_predicate self "isTrackingWaypoint")
              (do
                (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked self.associatedAdvancedRTSGameLayer self)
                (when (self.visitIfAtMidPoint geographicMapCellPosition)
                  (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit self.associatedAdvancedRTSGameLayer geographicMapCellPosition))
                (when (and (java_predicate self.currentGeographicMapCellHistoryP "isAllVisited2") (is-not self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance)))
                  (setv oldWaypointLayer self.currentTargetLayerInterfaceP)
                  (. (oldWaypointLayer.getWaypointBehavior) (getWaypoint) (visit self.associatedAdvancedRTSGameLayer))
                  (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED_SHORT self.basicColorFactory.GREEN))
                  (self.removeWaypoint self.currentTargetLayerInterfaceP self.unitWaypointStrings_pUnitWaypointBehavior2.ALL_VISITED)))
            (or (is self.currentTargetLayerInterfaceP None) self.waypointOverridesAttacking)
              (do
                (setv list_ (. (targetLayer.getWaypointBehavior) (getWaypoint) (getPathsListFromCacheOnly geographicMapCellPosition)))
                (self.setWaypointPathsList list_)
                (when (is self.waypointPathsListP None)
                  (setv self.waitingOnWaypointPath True)
                  (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.THINKING self.basicColorFactory.GREEN))
                  (self.runWaypointPathTask targetLayer)
                  (return))
                (self.setWaypointPath targetLayer))))))
    None)
  (defn wander [self]
    (when (java_predicate self.currentGeographicMapCellHistoryP "isAllVisited2")
      (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander self.associatedAdvancedRTSGameLayer)
      (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.WANDERING self.basicColorFactory.RED))
      (self.wanderPathsList.clear)
      (self.wanderPathsList.add (self.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList))
      (self.setRandomGeographicMapCellHistory self.wanderPathsList))
    (self.visitIfAtMidPoint (self.getCurrentPathGeographicMapCellPosition))
    (self.updateCurrentPathGeographicMapCellPosition)
    (self.associatedAdvancedRTSGameLayer.trackTo self.unitWaypointStrings_pUnitWaypointBehavior2.NEXT_PATH_NODE)
    None)
  (defn visitIfAtMidPoint [self #^ GeographicMapCellPosition geographicMapCellPosition]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (setv unitLayer self.associatedAdvancedRTSGameLayer)
    (when (and (is-not geographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION) (is self.nextUnvisitedPathGeographicMapCellPosition geographicMapCellPosition))
      (setv point (geographicMapCellPosition.getMidPoint))
      (setv afterNextPoint (self.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint))
      (setv beyondMidPoint True)
      (cond
        (= (geographicMapCellPosition.getColumn) (self.afterNextUnvisitedPathGeographicMapCellPosition.getColumn))
          None
        (< (point.getX) (afterNextPoint.getX))
          (when (< (+ (unitLayer.getXP) (unitLayer.getHalfWidth)) (point.getX))
            (setv beyondMidPoint False))
        True
          (when (> (+ (unitLayer.getXP) (unitLayer.getHalfWidth)) (point.getX))
            (setv beyondMidPoint False)))
      (cond
        (= (geographicMapCellPosition.getRow) (self.afterNextUnvisitedPathGeographicMapCellPosition.getRow))
          None
        (< (point.getY) (afterNextPoint.getY))
          (when (< (+ (unitLayer.getYP) (unitLayer.getHalfHeight)) (point.getY))
            (setv beyondMidPoint False))
        True
          (when (> (+ (unitLayer.getYP) (unitLayer.getHalfHeight)) (point.getY))
            (setv beyondMidPoint False)))
      (when beyondMidPoint
        (return (self.currentGeographicMapCellHistoryP.visit geographicMapCellPosition))))
    (return False))
  (defn processTargetList [self]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv self.targetWithoutCachedPathLayerInterface (CollidableDestroyableDamageableLayer.getNullInstance))
    (for [index (range (if (and (<= (setx _jw (- (. (self.getPossibleTargetList) (size)) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv layerInterface (. (self.getPossibleTargetList) (get index)))
      (if (java_predicate layerInterface "isDestroyed")
        (. (self.getPossibleTargetList) (remove layerInterface))
        (self.onEnemyMovement layerInterface)))
    (when (is-not self.targetWithoutCachedPathLayerInterface (CollidableDestroyableDamageableLayer.getNullInstance))
      (setv self.waitingOnTargetPath True)
      (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.THINKING_ABOUT_TARGET self.basicColorFactory.GREEN))
      (self.runWaypointPathTask self.currentTargetLayerInterfaceP))
    (. (self.getPossibleTargetList) (clear))
    None)
  (defn processTargeting [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.graphics.GPoint [GPoint])
    (if (and (is-not self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance)) (or (self.isInSensorRange self.currentTargetLayerInterfaceP (self.getCurrentTargetDistance)) (java_predicate self "isTrackingWaypoint")))
      (do
        (when (java_predicate self.currentTargetLayerInterfaceP "isDestroyed")
          (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed self.associatedAdvancedRTSGameLayer)
          (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.KILL self.basicColorFactory.ORANGE))
          (self.clearTarget)
          (return))
        (setv dx 0)
        (setv dy 0)
        (if (java_predicate self "isTrackingWaypoint")
          (do
            (self.updateCurrentPathGeographicMapCellPosition)
            (setv point (self.nextUnvisitedPathGeographicMapCellPosition.getMidPoint))
            (setv dx (- (+ (self.associatedAdvancedRTSGameLayer.getXP) (self.associatedAdvancedRTSGameLayer.getHalfWidth)) (point.getX)))
            (setv dy (- (+ (self.associatedAdvancedRTSGameLayer.getYP) (self.associatedAdvancedRTSGameLayer.getHalfHeight)) (point.getY)))
            (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting self.associatedAdvancedRTSGameLayer dx dy))
          (do
            (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint self.associatedAdvancedRTSGameLayer dx dy)
            (setv dx (- (+ (self.associatedAdvancedRTSGameLayer.getXP) (self.associatedAdvancedRTSGameLayer.getHalfWidth)) (+ (self.currentTargetLayerInterfaceP.getXP) (self.currentTargetLayerInterfaceP.getHalfWidth))))
            (setv dy (- (+ (self.associatedAdvancedRTSGameLayer.getYP) (self.associatedAdvancedRTSGameLayer.getHalfHeight)) (+ (self.currentTargetLayerInterfaceP.getYP) (self.currentTargetLayerInterfaceP.getHalfHeight))))))
        (self.associatedAdvancedRTSGameLayer.trackToDXY dx dy))
      (if (java_predicate (self.associatedAdvancedRTSGameLayer.getParentLayer) "isDestroyed")
        (self.wander)
        (do
          (when self.associatedAdvancedRTSGameLayer.showMoreCaptionStates
            (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.STOP self.basicColorFactory.YELLOW)))
          (self.associatedAdvancedRTSGameLayer.allStop))))
    None)
  (defn updateCurrentPathGeographicMapCellPosition [self]
    (self.setLastPathGeographicMapCellPosition (self.getCurrentPathGeographicMapCellPosition))
    (self.setCurrentPathGeographicMapCellPosition self.nextUnvisitedPathGeographicMapCellPosition)
    (setv self.nextUnvisitedPathGeographicMapCellPosition (self.currentGeographicMapCellHistoryP.getFirstUnvisited))
    (setv self.afterNextUnvisitedPathGeographicMapCellPosition (self.currentGeographicMapCellHistoryP.getAfterIfNotLast self.nextUnvisitedPathGeographicMapCellPosition))
    (when (is-not (self.getCurrentPathGeographicMapCellPosition) self.nextUnvisitedPathGeographicMapCellPosition)
      (self.progressTimeDelayHelper.setStartTimeTNT))
    None)
  (defn setWaypointPath [self #^ AdvancedRTSGameLayer waypointLayer]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (if (!= (self.waypointPathsListP.size) 0)
      (do
        (self.setCurrentTargetLayerInterface waypointLayer)
        (setv MAX 2147483647)
        (self.setCurrentTargetDistance MAX)
        (self.setRandomGeographicMapCellHistory self.waypointPathsListP))
      (do
        (. (waypointLayer.getWaypointBehavior) (getWaypoint) (visit self.associatedAdvancedRTSGameLayer))
        (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE_SHORT self.basicColorFactory.YELLOW))
        (self.removeWaypoint waypointLayer self.unitWaypointStrings_pUnitWaypointBehavior2.ALREADY_THERE)))
    None)
  (defn runWaypointPathTask [self #^ AdvancedRTSGameLayer waypointLayer]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (self.setWaypointPathsList UnitWaypointBehavior2.runningWaypointPathList)
    (when (java_predicate self.waypointPathRunnable "isRunning")
      (raise (Exception "Should never be running here")))
    (self.waypointPathRunnable.setRunning True)
    (self.waypointPathRunnable.setUnitLayer self.associatedAdvancedRTSGameLayer)
    (self.waypointPathRunnable.setTargetLayer waypointLayer)
    (self.pathFindingThreadPool.runTask self.waypointPathRunnable)
    None)
  (defn removeWaypoint [self #^ RTSLayer waypointLayer #^ str reason]
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint self.associatedAdvancedRTSGameLayer self waypointLayer reason)
    (self.targetList.remove waypointLayer)
    (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList self.associatedAdvancedRTSGameLayer self self.targetList)
    (when (is self.currentTargetLayerInterfaceP waypointLayer)
      (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear self.associatedAdvancedRTSGameLayer)
      (self.clearTarget))
    None)
  (defn clearTarget [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.game.tracking.TrackingEventHandler [TrackingEventHandler])
    (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget self.associatedAdvancedRTSGameLayer)
    (self.setCurrentTargetLayerInterface (CollidableDestroyableDamageableLayer.getNullInstance))
    (self.setTrackingWaypoint False)
    (setv MAX 2147483647)
    (self.setCurrentTargetDistance MAX)
    (. (TrackingEventHandler.getInstance) (fireEvent (self.associatedAdvancedRTSGameLayer.getTrackingEvent)))
    None)
  (defn isWaypointListEmptyOrOnlyTargets [self]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ self.targetList)
    (when (= (list_.size) 0)
      (return True))
    (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv layerInterface (list_.get index))
      (when (java_predicate layerInterface "isWaypointListEmptyOrOnlyTargets")
        (return False)))
    (return True))
  (defn isCloseRange [self #^ AdvancedRTSGameLayer layerInterface #^ int targetDistance]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (return (< targetDistance (+ self.closeRange (layerInterface.getHalfHeight)))))
  (defn isInSensorRange [self #^ CollidableDestroyableDamageableLayer layerInterface #^ int targetDistance]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (return (< targetDistance (+ self.sensorRange (layerInterface.getHalfHeight)))))
  (defn getCurrentTargetingStateString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv stringBuffer (StringMaker))
    (when (is-not self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance))
      (stringBuffer.append UnitWaypointBehavior2.TARGET_LAYER)
      (stringBuffer.append self.commonSeps.SPACE)
      (stringBuffer.append (self.currentTargetLayerInterfaceP.getName))
      (stringBuffer.append " with ")
      (stringBuffer.append UnitWaypointBehavior2.TARGET_DISTANCE)
      (stringBuffer.append self.commonSeps.SPACE)
      (stringBuffer.appendint (int (self.getCurrentTargetDistance))))
    (return (str stringBuffer)))
  (defn addWaypointFromUser [self #^ AdvancedRTSGameLayer advancedRTSGameLayer]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (when (java_predicate advancedRTSGameLayer "isDestroyed")
      (raise (Exception (+ "Trying to add a dead: " (java_str advancedRTSGameLayer)))))
    (self.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser self.associatedAdvancedRTSGameLayer advancedRTSGameLayer)
    (self.targetList.clear)
    (self.targetList.add advancedRTSGameLayer)
    (self.clearTarget)
    None)
  (defn addBuildingChase [self #^ AllBinaryLayer allbinaryLayer #^ GeographicMapCellPosition cellPosition]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (when (not (. (self.buildingSteeringVisitor.getList) (contains allbinaryLayer)))
      (. (self.buildingSteeringVisitor.getList) (add allbinaryLayer))
      (. (self.buildingSteeringVisitor.getPositionList) (add cellPosition)))
    (when (not (. (self.getSteeringVisitorList) (contains self.buildingSteeringVisitor)))
      (. (self.getSteeringVisitorList) (add self.buildingSteeringVisitor)))
    None)
  (defn buildingChase [self #^ AllBinaryLayer allbinaryLayer #^ GeographicMapCellPosition cellPosition]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return (self.associatedAdvancedRTSGameLayer.buildingChase allbinaryLayer cellPosition))))

; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.layer.AdvancedRTSGameLayer import AdvancedRTSGameLayer
; from org.allbinary.game.layer.MultipassWaypointPathRunnable import MultipassWaypointPathRunnable
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.WaypointPathRunnable import WaypointPathRunnable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.WaypointPathRunnableBase import WaypointPathRunnableBase
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.game.layer.waypoint.WaypointBase import WaypointBase
; from org.allbinary.game.tracking.TrackingEventHandler import TrackingEventHandler
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.java.bool.BooleanFactory import BooleanFactory
; from org.allbinary.math.LayerDistanceUtil import LayerDistanceUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.thread.PathFindingThreadPool import PathFindingThreadPool
; from org.allbinary.thread.ThreadPool import ThreadPool
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
(import org.allbinary.game.layer.unit.UnitWaypointStrings [UnitWaypointStrings])
(defn _UnitWaypointBehavior2_runningWaypointPathList []
  (import org.allbinary.util.BasicArrayList [BasicArrayList])
  (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
  (return (BasicArrayListD)))

(lazy_static UnitWaypointBehavior2 "runningWaypointPathList" _UnitWaypointBehavior2_runningWaypointPathList)

