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
(import time)
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import org.allbinary.game.layer.WaypointPathRunnableBase [WaypointPathRunnableBase])
(defclass [java_inherited_overloads] WaypointPathRunnable [WaypointPathRunnableBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn run [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition [GeographicMapCellPosition])
    (try
      (. (self.pathFindingLayer.getWaypointRunnableLogHelper) (start self.pathFindingLayer))
      (setv waypointBehavior (self.pathFindingLayer.getWaypointBehavior))
      (setv geographicMapCellPosition (self.pathFindingLayer.getCurrentGeographicMapCellPosition))
      (when (is geographicMapCellPosition None)
        (raise (Exception "Should never be running here")))
      (waypointBehavior.setWaypointPathsList (. (self.targetPathFindingLayer.getWaypointBehavior) (getWaypoint) (getPathsListRunnable geographicMapCellPosition)))
      (. (self.pathFindingLayer.getWaypointRunnableLogHelper) (end self.pathFindingLayer))
      (time.sleep (/ (+ 15 (* self.priorityP 2)) 1000))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)
        (self.setRunning False)))
    None)
  (defn isDone [self]
    (return True)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.media.graphics.geography.map.GeographicMapCellPosition import GeographicMapCellPosition

