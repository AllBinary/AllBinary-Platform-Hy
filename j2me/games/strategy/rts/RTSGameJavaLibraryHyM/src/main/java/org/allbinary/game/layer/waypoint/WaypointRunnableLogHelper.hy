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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass WaypointRunnableLogHelper []
  (setv #^ WaypointRunnableLogHelper instance None)
  (defn [staticmethod] getInstance []
    (return WaypointRunnableLogHelper.instance))
  (defn start [self pathFindingLayerInterface]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None)
  (defn end [self pathFindingLayerInterface]
    (import org.allbinary.game.layer.PathFindingLayerInterface [PathFindingLayerInterface])
    None))

; from org.allbinary.game.layer.PathFindingLayerInterface import PathFindingLayerInterface
(defn _WaypointRunnableLogHelper_instance []
  (return (WaypointRunnableLogHelper)))

(lazy_static WaypointRunnableLogHelper "instance" _WaypointRunnableLogHelper_instance)

