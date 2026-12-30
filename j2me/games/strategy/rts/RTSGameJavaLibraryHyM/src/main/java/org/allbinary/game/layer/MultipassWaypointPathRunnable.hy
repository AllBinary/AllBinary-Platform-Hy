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
(import java.lang.JavaRuntimeStatic [java_new_inner])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.thread.ARunnable [ARunnable])
(import org.allbinary.game.layer.WaypointPathRunnableBase [WaypointPathRunnableBase])
(defclass [java_inherited_overloads] MultipassWaypointPathRunnable [WaypointPathRunnableBase]
  (defclass [java_inherited_overloads] FirstRunnable [ARunnable]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "multipassWaypointPathRunnable" None))
      None)
    (defn _init_fields [self]
      (when (not-in "multipassWaypointPathRunnable" (vars self))
        (setv self.multipassWaypointPathRunnable None))
      None)
    (defn __init__ [self #^ MultipassWaypointPathRunnable multipassWaypointPathRunnable]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.multipassWaypointPathRunnable multipassWaypointPathRunnable)
      None)
    (defn run [self]
      (self.multipassWaypointPathRunnable.processFirstRunnable)
      None))
  (defclass [java_inherited_overloads] SecondRunnable [ARunnable]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "multipassWaypointPathRunnable" None))
      None)
    (defn _init_fields [self]
      (when (not-in "multipassWaypointPathRunnable" (vars self))
        (setv self.multipassWaypointPathRunnable None))
      None)
    (defn __init__ [self #^ MultipassWaypointPathRunnable multipassWaypointPathRunnable]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.multipassWaypointPathRunnable multipassWaypointPathRunnable)
      None)
    (defn run [self]
      (self.multipassWaypointPathRunnable.processSecondRunnable)
      None))
  (defclass [java_inherited_overloads] EndRunnable [ARunnable]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "multipassWaypointPathRunnable" None))
      None)
    (defn _init_fields [self]
      (when (not-in "multipassWaypointPathRunnable" (vars self))
        (setv self.multipassWaypointPathRunnable None))
      None)
    (defn __init__ [self #^ MultipassWaypointPathRunnable multipassWaypointPathRunnable]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.multipassWaypointPathRunnable multipassWaypointPathRunnable)
      None)
    (defn run [self]
      (self.multipassWaypointPathRunnable.processEndRunnable)
      None))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicArrayListUtil" None))
    (. (vars self) (setdefault "multipassState" None))
    (. (vars self) (setdefault "done" False))
    (. (vars self) (setdefault "list_" None))
    (. (vars self) (setdefault "pathFindingInfo" None))
    (. (vars self) (setdefault "FIRST_RUNNABLE" None))
    (. (vars self) (setdefault "SECOND_RUNNABLE" None))
    (. (vars self) (setdefault "END_RUNNABLE" None))
    (. (vars self) (setdefault "ALREADY_ENDED_RUNNABLE" None))
    (. (vars self) (setdefault "currentPassRunnable" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.media.graphics.geography.pathfinding.MultipassState [MultipassState])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    (setv self.multipassState (MultipassState))
    (setv self.done False)
    (setv self.list_ (self.basicArrayListUtil.getImmutableInstance))
    (setv self.pathFindingInfo (. (NullUtil.getInstance) NULL_OBJECT))
    (setv self.FIRST_RUNNABLE (java_new_inner self MultipassWaypointPathRunnable.FirstRunnable self))
    (setv self.SECOND_RUNNABLE (java_new_inner self MultipassWaypointPathRunnable.SecondRunnable self))
    (setv self.END_RUNNABLE (java_new_inner self MultipassWaypointPathRunnable.EndRunnable self))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66915 [ARunnable]
      (defn run [self]
        (raise (RuntimeError))))
    (setv self.ALREADY_ENDED_RUNNABLE (_JavaListenerN66915))
    (setv self.currentPassRunnable self.FIRST_RUNNABLE)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn setRunning [self #^ bool isRunning]
    (setv self.runningP isRunning)
    (when self.runningP
      (self.reset)
      (setv self.done False))
    None)
  (defn run [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (try
      (self.currentPassRunnable.run)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)
        (self.setRunning False)))
    None)
  (defn reset2 [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.multipassState.step 0)
    (setv self.multipassState.iteration 0)
    (setv self.multipassState.iteration2 0)
    (setv self.pathFindingInfo (. (NullUtil.getInstance) NULL_OBJECT))
    None)
  (defn finish [self]
    (self.reset2)
    (setv self.currentPassRunnable self.ALREADY_ENDED_RUNNABLE)
    (setv self.done True)
    None)
  (defn isDone [self]
    (return self.done))
  (defn reset [self]
    (self.reset2)
    (setv self.currentPassRunnable self.FIRST_RUNNABLE)
    (setv self.done False)
    None)
  (defn processFirstRunnable [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (try
      (. (self.pathFindingLayer.getWaypointRunnableLogHelper) (start self.pathFindingLayer))
      (self.reset2)
      (setv geographicMapCellPosition (self.pathFindingLayer.getCurrentGeographicMapCellPosition))
      (when (is geographicMapCellPosition None)
        (raise (Exception "Should never be running here")))
      (setv self.pathFindingInfo (. (self.targetPathFindingLayer.getWaypointBehavior) (getWaypoint) (getPathFindingInfo geographicMapCellPosition)))
      (setv localPathFindingInfo self.pathFindingInfo)
      (setv self.list_ (. (self.targetPathFindingLayer.getWaypointBehavior) (getWaypoint) (getPathsList geographicMapCellPosition localPathFindingInfo self.multipassState)))
      (if (is-not self.list_ (self.basicArrayListUtil.getImmutableInstance))
        (self.END_RUNNABLE.run)
        (setv self.currentPassRunnable self.SECOND_RUNNABLE))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)
        (self.setRunning False)
        (self.finish)))
    None)
  (defn processSecondRunnable [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo [PathFindingInfo])
    (try
      (setv geographicMapCellPosition (self.pathFindingLayer.getCurrentGeographicMapCellPosition))
      (setv localPathFindingInfo self.pathFindingInfo)
      (setv self.list_ (. (self.targetPathFindingLayer.getWaypointBehavior) (getWaypoint) (getPathsList geographicMapCellPosition localPathFindingInfo self.multipassState)))
      (when (is-not self.list_ (self.basicArrayListUtil.getImmutableInstance))
        (self.END_RUNNABLE.run))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)
        (self.setRunning False)
        (self.finish)))
    None)
  (defn processEndRunnable [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv waypointBehavior (self.pathFindingLayer.getWaypointBehavior))
      (waypointBehavior.setWaypointPathsList self.list_)
      (. (self.pathFindingLayer.getWaypointRunnableLogHelper) (end self.pathFindingLayer))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)
        (self.setRunning False)))
    (self.finish)
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition
; from org.allbinary.media.graphics.geography.pathfinding.MultipassState import MultipassState
; from org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo import PathFindingInfo
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil

