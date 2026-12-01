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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.combat.destroy.DestroyableInterface [DestroyableInterface])
(import org.allbinary.game.identification.GroupInterfaceCompositeInterface [GroupInterfaceCompositeInterface])
(import org.allbinary.game.input.GameKeyEventSourceInterface [GameKeyEventSourceInterface])
(import org.allbinary.game.layer.waypoint.WaypointLayerInterface [WaypointLayerInterface])
; Java interface
(defclass [java_inherited_overloads] PathFindingLayerInterface [#* (java_bases WaypointLayerInterface GameKeyEventSourceInterface GroupInterfaceCompositeInterface DestroyableInterface)]
  (defn getEndGeographicMapCellPositionList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn shouldHandleStartSameAsEnd [self]
    (raise (NotImplementedError)))
  (defn getGeographicMapCellPositionArea [self]
    (raise (NotImplementedError)))
  (defn getHudPaintable [self]
    (raise (NotImplementedError)))
  (defn handleCost [self ownerLayer]
    (raise (NotImplementedError)))
  (defn getParentLayer [self]
    (raise (NotImplementedError)))
  (defn getRTSLayer2LogHelper [self]
    (raise (NotImplementedError)))
  (defn setTarget [self targetGameLayer]
    (raise (NotImplementedError))))

; from org.allbinary.util.BasicArrayList import BasicArrayList

