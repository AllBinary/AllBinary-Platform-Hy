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
(import org.allbinary.game.layer.waypoint.WaypointRunnableLogHelper [WaypointRunnableLogHelper])
(defclass [java_inherited_overloads] WaypointRunnableSelectedLogHelper [WaypointRunnableLogHelper]
  (setv #^ WaypointRunnableSelectedLogHelper instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return WaypointRunnableSelectedLogHelper.instanceC))
  (defn start [self pathFindingLayerInterface]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append self.commonStrings.START_RUNNABLE))) self self.commonStrings.RUN)
    None)
  (defn end [self pathFindingLayerInterface]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append (pathFindingLayerInterface.getName)) (append self.commonStrings.END_RUNNABLE))) self self.commonStrings.RUN)
    None))

; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _WaypointRunnableSelectedLogHelper_instanceC []
  (return (WaypointRunnableSelectedLogHelper)))

(lazy_static WaypointRunnableSelectedLogHelper "instanceC" _WaypointRunnableSelectedLogHelper_instanceC)

