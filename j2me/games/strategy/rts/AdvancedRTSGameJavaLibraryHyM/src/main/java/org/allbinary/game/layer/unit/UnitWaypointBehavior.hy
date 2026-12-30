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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
(import org.allbinary.game.layer.waypoint.event.WaypointEventListenerInterface [WaypointEventListenerInterface])
(defclass [java_inherited_overloads] UnitWaypointBehavior [#* (java_bases WaypointBehaviorBase WaypointEventListenerInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonSeps" None))
    (. (vars self) (setdefault "unitWaypointStrings" None))
    (. (vars self) (setdefault "longWeaponRange" 0))
    (. (vars self) (setdefault "sensorAction" None))
    (. (vars self) (setdefault "completeTimeDelayHelper" None))
    (. (vars self) (setdefault "currentGeographicMapCellHistoryP" None))
    (. (vars self) (setdefault "lastPathGeographicMapCellPosition" None))
    (. (vars self) (setdefault "currentPathGeographicMapCellPosition" None))
    (. (vars self) (setdefault "FAKE_WAYPOINT_LAYER" None))
    (. (vars self) (setdefault "targetList" None))
    (. (vars self) (setdefault "possibleTargetList" None))
    (. (vars self) (setdefault "associatedAdvancedRTSGameLayer" None))
    (. (vars self) (setdefault "moving" False))
    (. (vars self) (setdefault "movingFromStopped" False))
    (. (vars self) (setdefault "waypointPathsListP" None))
    (. (vars self) (setdefault "currentTargetDistance" 0))
    (. (vars self) (setdefault "currentTargetLayerInterfaceP" None))
    (. (vars self) (setdefault "trackingWaypoint" False))
    (. (vars self) (setdefault "repeatedToLong" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.SensorActionFactory [SensorActionFactory])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.unitWaypointStrings (UnitWaypointStrings.getInstance))
    (setv self.longWeaponRange 0)
    (setv self.sensorAction (. (SensorActionFactory.getInstance) ATTACK))
    (when (not-in "completeTimeDelayHelper" (vars self))
      (setv self.completeTimeDelayHelper None))
    (when (not-in "currentGeographicMapCellHistoryP" (vars self))
      (setv self.currentGeographicMapCellHistoryP None))
    (setv self.lastPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (setv self.currentPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (when (not-in "FAKE_WAYPOINT_LAYER" (vars self))
      (setv self.FAKE_WAYPOINT_LAYER None))
    (when (not-in "targetList" (vars self))
      (setv self.targetList None))
    (when (not-in "possibleTargetList" (vars self))
      (setv self.possibleTargetList None))
    (when (not-in "associatedAdvancedRTSGameLayer" (vars self))
      (setv self.associatedAdvancedRTSGameLayer None))
    (setv self.moving False)
    (setv self.movingFromStopped False)
    (setv self.waypointPathsListP (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (setv self.currentTargetDistance 2147483647)
    (setv self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance))
    (when (not-in "trackingWaypoint" (vars self))
      (setv self.trackingWaypoint False))
    (setv self.repeatedToLong (TimeDelayHelper 22000))
    None)
  (defn __init__ [self #^ UnitLayer associatedAdvancedRTSGameLayer #^ CollidableDestroyableDamageableLayer fakeWaypoint]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.associatedAdvancedRTSGameLayer associatedAdvancedRTSGameLayer)
    (setv self.completeTimeDelayHelper (TimeDelayHelper 30000))
    (setv self.targetList (BasicArrayListD))
    (setv self.possibleTargetList (BasicArrayListD))
    (self.setWaypointPathsList (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (setv self.currentGeographicMapCellHistoryP (GeographicMapCellHistory))
    (setv self.FAKE_WAYPOINT_LAYER fakeWaypoint)
    None)
  (defn initRange [self #^ int weaponRange]
    (setv self.longWeaponRange (java_idiv weaponRange 2))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onWaypointEvent [self #^ RTSLayerEvent event]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.RTSLayerEvent [RTSLayerEvent])
    (setv advancedRTSGameLayer (event.getRtsLayer))
    (self.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent self.associatedAdvancedRTSGameLayer advancedRTSGameLayer)
    (cond
      (java_predicate self.associatedAdvancedRTSGameLayer "isSelected")
        (self.addWaypointFromUser advancedRTSGameLayer)
      (advancedRTSGameLayer.shouldAddWaypointFromBuilding)
        (self.addWaypointFromBuilding advancedRTSGameLayer))
    None)
  (defn addWaypointFromUser [self #^ AdvancedRTSGameLayer advancedRTSGameLayer]
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    None)
  (defn addWaypointFromBuilding [self #^ AdvancedRTSGameLayer advancedRTSGameLayer]
    (import org.allbinary.game.input.form.PrimaryWaypointHelper [PrimaryWaypointHelper])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (when (or (is advancedRTSGameLayer (. (PrimaryWaypointHelper.getInstance) (getWaypointLayer))) (is (advancedRTSGameLayer.getParentLayer) (self.associatedAdvancedRTSGameLayer.getParentLayer)))
      (when (not (self.targetList.contains advancedRTSGameLayer))
        (self.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding self.associatedAdvancedRTSGameLayer advancedRTSGameLayer)
        (when (java_predicate advancedRTSGameLayer "isDestroyed")
          (raise (Exception (+ "Trying to add a dead: " (java_str advancedRTSGameLayer)))))
        (self.targetList.add advancedRTSGameLayer)
        (self.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList self.associatedAdvancedRTSGameLayer advancedRTSGameLayer self.targetList)))
    None)
  (defn isWaypointListEmptyOrOnlyTargets [self]
    (return False))
  (defn insertWaypoint [self #^ int index #^ CollidableDestroyableDamageableLayer rtsLayer]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (when (self.canInsertWaypoint index rtsLayer)
      (self.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint self.associatedAdvancedRTSGameLayer index rtsLayer (self.getName))
      (when (java_predicate rtsLayer "isDestroyed")
        (raise (Exception (+ "Trying to add a dead: " (java_str rtsLayer)))))
      (self.targetList.addAt index rtsLayer)
      (self.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList self.associatedAdvancedRTSGameLayer index rtsLayer (self.getName) self.targetList)
      (return True))
    (return False))
  (defn move [self]
    (if (java_predicate self "isMoving")
      (self.setMovingFromStopped False)
      (self.setMovingFromStopped True))
    (self.setMoving False)
    None)
  (defn setRandomGeographicMapCellHistory [self #^ BasicArrayList pathsList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv size (pathsList.size))
    (self.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList self.associatedAdvancedRTSGameLayer pathsList)
    (when (> size 0)
      (setv geographicMapCellPositionBasicArrayList (. (BasicArrayListUtil.getInstance) (getRandom pathsList)))
      (self.setGeographicMapCellHistoryPath geographicMapCellPositionBasicArrayList))
    None)
  (defn setGeographicMapCellHistoryPath [self #^ BasicArrayList geographicMapCellPositionBasicArrayList]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory [SimpleGeographicMapCellPositionFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.lastPathGeographicMapCellPosition SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)
    (when self.associatedAdvancedRTSGameLayer.showMoreCaptionStates
      (. (self.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper) (update self.unitWaypointStrings.PATHING (. (BasicColorFactory.getInstance) GREEN))))
    (self.currentGeographicMapCellHistoryP.init)
    (self.associatedAdvancedRTSGameLayer.init self.currentGeographicMapCellHistoryP geographicMapCellPositionBasicArrayList)
    (self.setTrackingWaypoint True)
    (. (self.getCompleteTimeDelayHelper) (setStartTimeTNT))
    None)
  (defn canInsertWaypoint [self #^ int index #^ CollidableDestroyableDamageableLayer rtsLayer]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (cond
      (> (self.targetList.size) 4)
        None
      (self.targetList.contains rtsLayer)
        None
      True
        (return True))
    (return False))
  (defn addBuildingChase [self #^ AllBinaryLayer allbinaryLayer #^ GeographicMapCellPosition cellPosition]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    None)
  (defn moveAwayFromBuilding [self #^ BuildingLayer buildingLayer]
    (import org.allbinary.game.layer.building.BuildingLayer [BuildingLayer])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv geographicMapCellPosition (self.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition))
    (setv list_ (buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList))
    (when (list_.contains geographicMapCellPosition)
      (when (self.insertWaypoint 0 self.FAKE_WAYPOINT_LAYER)
        (self.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding self.associatedAdvancedRTSGameLayer)
        (self.setCurrentTargetLayerInterface self.FAKE_WAYPOINT_LAYER)
        (setv pathsList (buildingLayer.getMoveOutOfBuildAreaPath geographicMapCellPosition))
        (self.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory pathsList)))
    None)
  (defn needToMove [self]
    (import org.allbinary.game.layer.SensorActionFactory [SensorActionFactory])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (self.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove self.associatedAdvancedRTSGameLayer self)
    (when (or (java_predicate self "isTrackingWaypoint") (is self.sensorAction (. (SensorActionFactory.getInstance) EVADE)) (and (is-not self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance)) (>= (self.getCurrentTargetDistance) (+ self.longWeaponRange (self.currentTargetLayerInterfaceP.getHalfHeight)))))
      (self.repeatedToLong.setStartTimeTNT)
      (return True))
    (when (java_predicate self.repeatedToLong "isTimeTNT")
      (setv message (+ "Repeating too long: " (if (is-not (setx _js (self.getMovementLogicAsString)) None) _js "null")))
      (ForcedLogUtil.log message self.associatedAdvancedRTSGameLayer))
    (return False))
  (defn getMovementLogicAsString [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "isTrackingWaypoint: ")
    (stringBuffer.appendboolean (java_predicate self "isTrackingWaypoint"))
    (stringBuffer.append " sensorAction: ")
    (stringBuffer.append self.sensorAction.name)
    (stringBuffer.append " getCurrentTargetLayerInterface: ")
    (stringBuffer.append (. (StringUtil.getInstance) (toString self.currentTargetLayerInterfaceP)))
    (when (is-not self.currentTargetLayerInterfaceP (CollidableDestroyableDamageableLayer.getNullInstance))
      (stringBuffer.append " Target Range: ")
      (stringBuffer.appendint (self.getCurrentTargetDistance))
      (stringBuffer.append " >= ")
      (stringBuffer.appendint (int (+ self.longWeaponRange (self.currentTargetLayerInterfaceP.getHalfHeight)))))
    (return (str stringBuffer)))
  (defn isMovingFromStopped [self]
    (return self.movingFromStopped))
  (defn setMovingFromStopped [self #^ bool movingFromStopped]
    (setv self.movingFromStopped movingFromStopped)
    None)
  (defn setWaypointPathsList [self #^ BasicArrayList waypointPathsList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.waypointPathsListP waypointPathsList)
    None)
  (defn getWaypointPathsList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.waypointPathsListP))
  (defn isMoving [self]
    (return self.moving))
  (defn setMoving [self #^ bool moving]
    (setv self.moving moving)
    None)
  (defn isTrackingWaypoint [self]
    (return self.trackingWaypoint))
  (defn getPossibleTargetList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.possibleTargetList))
  (defn setLastPathGeographicMapCellPosition [self #^ GeographicMapCellPosition lastPathGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv self.lastPathGeographicMapCellPosition lastPathGeographicMapCellPosition)
    None)
  (defn getLastPathGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.lastPathGeographicMapCellPosition))
  (defn setCurrentPathGeographicMapCellPosition [self #^ GeographicMapCellPosition currentPathGeographicMapCellPosition]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (setv self.currentPathGeographicMapCellPosition currentPathGeographicMapCellPosition)
    None)
  (defn getCurrentPathGeographicMapCellPosition [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (return self.currentPathGeographicMapCellPosition))
  (defn setSensorAction [self #^ SensorAction sensorAction]
    (import org.allbinary.game.layer.SensorAction [SensorAction])
    (setv self.sensorAction sensorAction)
    None)
  (defn getSensorAction [self]
    (import org.allbinary.game.layer.SensorAction [SensorAction])
    (return self.sensorAction))
  (defn setCurrentTargetLayerInterface [self #^ CollidableDestroyableDamageableLayer currentTargetLayerInterface]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (setv self.currentTargetLayerInterfaceP currentTargetLayerInterface)
    None)
  (defn getCurrentTargetLayerInterface [self]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (return self.currentTargetLayerInterfaceP))
  (defn setCurrentTargetDistance [self #^ int currentTargetDistance]
    (setv self.currentTargetDistance currentTargetDistance)
    None)
  (defn getCurrentTargetDistance [self]
    (return self.currentTargetDistance))
  (defn getCompleteTimeDelayHelper [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (return self.completeTimeDelayHelper))
  (defn getCurrentGeographicMapCellHistory [self]
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellHistory [GeographicMapCellHistory])
    (return self.currentGeographicMapCellHistoryP))
  (defn setTrackingWaypoint [self #^ bool trackingWaypoint]
    (setv self.trackingWaypoint trackingWaypoint)
    None))

; from org.allbinary.game.input.form.PrimaryWaypointHelper import PrimaryWaypointHelper
; from org.allbinary.game.layer.AdvancedRTSGameLayer import AdvancedRTSGameLayer
; from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
; from org.allbinary.game.layer.SensorAction import SensorAction
; from org.allbinary.game.layer.SensorActionFactory import SensorActionFactory
; from org.allbinary.game.layer.building.BuildingLayer import BuildingLayer
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.media.graphics.geography.map.GeographicMapCellHistory import GeographicMapCellHistory
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.map.SimpleGeographicMapCellPositionFactory import SimpleGeographicMapCellPositionFactory
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(import org.allbinary.game.layer.unit.UnitWaypointStrings [UnitWaypointStrings])

