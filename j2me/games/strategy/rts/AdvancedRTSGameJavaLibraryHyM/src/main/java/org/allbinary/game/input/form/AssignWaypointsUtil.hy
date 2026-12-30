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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AssignWaypointsUtil []
  (setv #^ AssignWaypointsUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (import org.allbinary.game.layer.RTSLayerEvent [RTSLayerEvent])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.WAYPOINT_EVENT (RTSLayerEvent NullPathFindingLayer.NULL_PATH_FINDING_LAYER))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AssignWaypointsUtil.instance))
  (defn set [self #^ UnitLayer unitLayer #^ AdvancedRTSGameLayer ownerAdvancedRTSGameLayer]
    (import org.allbinary.game.input.form.PrimaryWaypointHelper [PrimaryWaypointHelper])
    (import org.allbinary.game.layer.AdvancedRTSGameLayer [AdvancedRTSGameLayer])
    (import org.allbinary.game.layer.NullPathFindingLayer [NullPathFindingLayer])
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.game.layer.RTSLayer [RTSLayer])
    (import org.allbinary.game.layer.unit.UnitLayer [UnitLayer])
    (import org.allbinary.game.layer.unit.UnitWaypointBehavior [UnitWaypointBehavior])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv list_ (. (ownerAdvancedRTSGameLayer.getWaypointBehavior) (getOwnedWaypointList)))
      (setv unitWaypointBehavior (unitLayer.getWaypointBehavior))
      (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (setv ownedWaypointLayer (list_.get index))
        (self.WAYPOINT_EVENT.setRtsLayer ownedWaypointLayer)
        (unitWaypointBehavior.onWaypointEvent self.WAYPOINT_EVENT))
      (setv waypointLayer (. (PrimaryWaypointHelper.getInstance) (getWaypointLayer)))
      (when (is-not waypointLayer NullPathFindingLayer.NULL_PATH_FINDING_LAYER)
        (self.WAYPOINT_EVENT.setRtsLayer waypointLayer)
        (unitWaypointBehavior.onWaypointEvent self.WAYPOINT_EVENT))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "set" e)))
    None))

; from org.allbinary.game.layer.AdvancedRTSGameLayer import AdvancedRTSGameLayer
; from org.allbinary.game.layer.NullPathFindingLayer import NullPathFindingLayer
; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.game.layer.RTSLayer import RTSLayer
; from org.allbinary.game.layer.RTSLayerEvent import RTSLayerEvent
; from org.allbinary.game.layer.unit.UnitLayer import UnitLayer
; from org.allbinary.game.layer.unit.UnitWaypointBehavior import UnitWaypointBehavior
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _AssignWaypointsUtil_instance []
  (return (AssignWaypointsUtil)))

(lazy_static AssignWaypointsUtil "instance" _AssignWaypointsUtil_instance)

