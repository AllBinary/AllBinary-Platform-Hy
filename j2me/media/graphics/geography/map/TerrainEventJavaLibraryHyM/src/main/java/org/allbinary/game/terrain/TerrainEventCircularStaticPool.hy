;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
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
; package org.allbinary.game.terrain
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TerrainEventCircularStaticPool []
  (setv #^ TerrainEventCircularStaticPool instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.util.event.AllBinaryEventCircularPool [AllBinaryEventCircularPool])
    (setv self.EVENT_POOL (AllBinaryEventCircularPool 20))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TerrainEventCircularStaticPool.instance))
  (defn init [self]
    (import org.allbinary.game.terrain.TerrainEventFactory [TerrainEventFactory])
    (self.EVENT_POOL.initAllBinaryEventCircularPool (TerrainEventFactory))
    None)
  (defn getNext [self basicTerrainInfo]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getNext_unlocked") (__get__ self __class__)) basicTerrainInfo)))
    None)
  (defn _getNext_unlocked [self basicTerrainInfo]
    (setv trackingEvent (self.EVENT_POOL.getNextInstance))
    (trackingEvent.setBasicTerrainInfoForCircularStaticPool basicTerrainInfo)
    (return trackingEvent)))

; from org.allbinary.logic.util.event.AllBinaryEventCircularPool import AllBinaryEventCircularPool
(defn _TerrainEventCircularStaticPool_instance []
  (return (TerrainEventCircularStaticPool)))

(lazy_static TerrainEventCircularStaticPool "instance" _TerrainEventCircularStaticPool_instance)

