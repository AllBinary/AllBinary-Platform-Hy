; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.layer.waypoint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.waypoint.WaypointLogHelper [WaypointLogHelper])
(defclass [java_inherited_overloads] WaypointSelectedLogHelper [WaypointLogHelper]
  (setv #^ WaypointSelectedLogHelper instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonSeps" None))
    (. (vars self) (setdefault "stringUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.stringUtil (StringUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return WaypointSelectedLogHelper.instanceC))
  (defn onWaypointEvent [self associatedAdvancedRTSGameLayer advancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (associatedAdvancedRTSGameLayer.getName))
    (stringBuffer.append " onWaypointEvent: ")
    (stringBuffer.append (advancedRTSGameLayer.getName))
    (when (is-not (advancedRTSGameLayer.getParentLayer) None)
      (stringBuffer.append " With Parent: ")
      (stringBuffer.append (. (advancedRTSGameLayer.getParentLayer) (getName))))
    (self.logUtil.putF (str stringBuffer) self "onWaypointEvent")
    None)
  (defn addWaypointFromBuilding [self associatedAdvancedRTSGameLayer advancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (associatedAdvancedRTSGameLayer.getName))
    (stringBuffer.append " Adding Waypoint: ")
    (stringBuffer.append (advancedRTSGameLayer.getName))
    (when (is-not (advancedRTSGameLayer.getParentLayer) None)
      (stringBuffer.append " With Parent: ")
      (stringBuffer.append (. (advancedRTSGameLayer.getParentLayer) (getName))))
    (self.logUtil.putF (str stringBuffer) self "selected: onWaypointEvent")
    None)
  (defn addWaypointFromBuildingList [self associatedAdvancedRTSGameLayer advancedRTSGameLayer list_]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (associatedAdvancedRTSGameLayer.getName))
    (stringBuffer.append " Waypoints: ")
    (stringBuffer.append (self.stringUtil.toString list_))
    (self.logUtil.putF (str stringBuffer) self "selected: onWaypointEvent")
    None)
  (defn insertWaypoint [self associatedAdvancedRTSGameLayer index rtsLayer waypointName]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (associatedAdvancedRTSGameLayer.getName))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append waypointName)
    (stringBuffer.append " Insert: ")
    (stringBuffer.append (rtsLayer.getName))
    (stringBuffer.append " for Waypoint: ")
    (self.logUtil.putF (str stringBuffer) self "selected: insertWaypoint")
    None)
  (defn insertWaypointList [self associatedAdvancedRTSGameLayer index rtsLayer waypointName list_]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (associatedAdvancedRTSGameLayer.getName))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append waypointName)
    (stringBuffer.append " Insert: ")
    (stringBuffer.append (rtsLayer.getName))
    (stringBuffer.append " Waypoints: ")
    (stringBuffer.append (self.stringUtil.toString list_))
    (self.logUtil.putF (str stringBuffer) self "selected: insertWaypoint")
    None)
  (defn setRandomGeographicMapCellHistoryList [self associatedAdvancedRTSGameLayer pathsList]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (pathsList.size))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (associatedAdvancedRTSGameLayer.getName))
    (stringBuffer.append self.commonSeps.SPACE)
    (stringBuffer.append (. (CommonLabels.getInstance) START))
    (stringBuffer.appendint size)
    (stringBuffer.append " -> ")
    (stringBuffer.append (self.stringUtil.toString pathsList))
    (self.logUtil.putF (str stringBuffer) self "selected: setRandomGeographicMapCellHistory")
    None)
  (defn moveAwayFromBuilding [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " Trying to move away from building"))) self "selected: moveAwayFromBuilding")
    None)
  (defn needToMove [self associatedAdvancedRTSGameLayer unitWaypointBehavior]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.WaypointBehaviorBase [WaypointBehaviorBase])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append (unitWaypointBehavior.getMovementLogicAsString)))) self "needToMove")
    None)
  (defn setRandomGeographicMapCellHistory [self associatedAdvancedRTSGameLayer]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " pathsList is null"))) self "setRandomGeographicMapCellHistory")
    None)
  (defn setCurrentPathGeographicMapCellPosition [self associatedAdvancedRTSGameLayer existingCurrentPathGeographicMapCellPosition currentPathGeographicMapCellPosition]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (when (is existingCurrentPathGeographicMapCellPosition None)
      (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " currentPathGeographicMapCellPosition: ") (append (self.stringUtil.toString currentPathGeographicMapCellPosition)))) self "setCurrentPathGeographicMapCellPosition"))
    None)
  (defn setNextUnvisitedPathGeographicMapCellPosition [self associatedAdvancedRTSGameLayer existingNextUnvisitedPathGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (when (!= existingNextUnvisitedPathGeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition)
      (self.logUtil.putF (str (. (StringMaker) (append (associatedAdvancedRTSGameLayer.getName)) (append " nextUnvisitedPathGeographicMapCellPosition: ") (append (self.stringUtil.toString nextUnvisitedPathGeographicMapCellPosition)))) self "setNextUnvisitedPathGeographicMapCellPosition"))
    None))

; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.WaypointBehaviorBase import WaypointBehaviorBase
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _WaypointSelectedLogHelper_instanceC []
  (return (WaypointSelectedLogHelper)))

(lazy_static WaypointSelectedLogHelper "instanceC" _WaypointSelectedLogHelper_instanceC)

