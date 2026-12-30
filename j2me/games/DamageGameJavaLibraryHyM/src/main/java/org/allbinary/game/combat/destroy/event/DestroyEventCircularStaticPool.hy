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
; package org.allbinary.game.combat.destroy.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DestroyEventCircularStaticPool []
  (setv #^ DestroyEventCircularStaticPool instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.util.event.AllBinaryEventCircularPool [AllBinaryEventCircularPool])
    (setv self.EVENT_POOL (AllBinaryEventCircularPool 20))
    None)
  (defn [staticmethod] getInstance []
    (return DestroyEventCircularStaticPool.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self #^ AllBinaryGameCanvas combatGameCanvas]
    (import org.allbinary.game.combat.destroy.event.DestroyEventFactory [DestroyEventFactory])
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (self.EVENT_POOL.initAllBinaryEventCircularPool (DestroyEventFactory combatGameCanvas))
    None)
  (defn getInstanceForLayer [self #^ AllBinaryLayer layerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv destroyedEvent (self.EVENT_POOL.getNextInstance))
    (destroyedEvent.setLayerInterfaceForCircularStaticPool layerInterface)
    (return destroyedEvent)))

; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.util.event.AllBinaryEventCircularPool import AllBinaryEventCircularPool
(defn _DestroyEventCircularStaticPool_instance []
  (return (DestroyEventCircularStaticPool)))

(lazy_static DestroyEventCircularStaticPool "instance" _DestroyEventCircularStaticPool_instance)

