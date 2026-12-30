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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TrackingEventCircularStaticPool []
  (setv #^ TrackingEventCircularStaticPool instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.util.event.AllBinaryEventCircularPool [AllBinaryEventCircularPool])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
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
  (defn getNextInstance [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (with [(java_monitor self.lockObject)]
      (setv trackingEvent (self.EVENT_POOL.getNextInstance))
      (trackingEvent.setLayerInterfaceForCircularStaticPool layerInterface)
      (return trackingEvent))
    None))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.util.event.AllBinaryEventCircularPool import AllBinaryEventCircularPool
; from org.allbinary.thread.SynchObject import SynchObject
(defn _TrackingEventCircularStaticPool_instance []
  (return (TrackingEventCircularStaticPool)))

(lazy_static TrackingEventCircularStaticPool "instance" _TrackingEventCircularStaticPool_instance)

