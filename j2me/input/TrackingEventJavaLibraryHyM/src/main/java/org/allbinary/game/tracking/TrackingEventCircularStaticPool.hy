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
; package org.allbinary.game.tracking
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TrackingEventCircularStaticPool []
  (setv #^ TrackingEventCircularStaticPool instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.util.event.AllBinaryEventCircularPool [AllBinaryEventCircularPool])
    (setv self.EVENT_POOL (AllBinaryEventCircularPool 20))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TrackingEventCircularStaticPool.instance))
  (defn init [self]
    (import org.allbinary.game.tracking.TrackingEventFactory [TrackingEventFactory])
    (self.EVENT_POOL.initAllBinaryEventCircularPool (TrackingEventFactory))
    None)
  (defn getNextInstance [self layerInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getNextInstance_unlocked") (__get__ self __class__)) layerInterface)))
    None)
  (defn _getNextInstance_unlocked [self layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv trackingEvent (self.EVENT_POOL.getNextInstance))
    (trackingEvent.setLayerInterfaceForCircularStaticPool layerInterface)
    (return trackingEvent)))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.util.event.AllBinaryEventCircularPool import AllBinaryEventCircularPool
(defn _TrackingEventCircularStaticPool_instance []
  (return (TrackingEventCircularStaticPool)))

(lazy_static TrackingEventCircularStaticPool "instance" _TrackingEventCircularStaticPool_instance)

