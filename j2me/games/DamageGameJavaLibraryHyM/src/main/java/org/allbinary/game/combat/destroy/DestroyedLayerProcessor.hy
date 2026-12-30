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
; package org.allbinary.game.combat.destroy
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.layer.BasicLayerProcessor [BasicLayerProcessor])
(defclass [java_inherited_overloads] DestroyedLayerProcessor [BasicLayerProcessor]
  (setv #^ BasicLayerProcessor DESTROYED_LAYER_PROCESSOR None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] init []
    (setv DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR (DestroyedLayerProcessor))
    None)
  (defn [staticmethod] getInstance []
    (return DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR))
  (defn process [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool [DestroyEventCircularStaticPool])
    (import org.allbinary.game.combat.destroy.event.DestroyedEvent [DestroyedEvent])
    (import org.allbinary.game.combat.destroy.event.DestroyedEventHandler [DestroyedEventHandler])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (self.getList))
    (setv size (list_.size))
    (setv destroyedEventHandler (DestroyedEventHandler.getInstance))
    (setv destroyEventCircularStaticPool (DestroyEventCircularStaticPool.getInstance))
    (setv destroyedEvent None)
    (setv layerInterface None)
    (for [index (range 0 size)]
      (setv layerInterfaceCanBeNull (get list_.objectArray index))
      (if (is-not layerInterfaceCanBeNull None)
        (do
          (setv layerInterface layerInterfaceCanBeNull)
          (allBinaryLayerManager.remove layerInterface)
          (setv destroyedEvent (destroyEventCircularStaticPool.getInstanceForLayer layerInterface))
          (destroyedEventHandler.fireEvent destroyedEvent)
          (layerInterface.release))
        (setv commonStrings (CommonStrings.getInstance))))
    (list_.clear)
    None))

; from org.allbinary.game.combat.destroy.event.DestroyEventCircularStaticPool import DestroyEventCircularStaticPool
; from org.allbinary.game.combat.destroy.event.DestroyedEvent import DestroyedEvent
; from org.allbinary.game.combat.destroy.event.DestroyedEventHandler import DestroyedEventHandler
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _DestroyedLayerProcessor_DESTROYED_LAYER_PROCESSOR []
  (return BasicLayerProcessor.NULL_LAYER_PROCESSOR))

(lazy_static DestroyedLayerProcessor "DESTROYED_LAYER_PROCESSOR" _DestroyedLayerProcessor_DESTROYED_LAYER_PROCESSOR)

