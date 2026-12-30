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
; package org.allbinary.game.layer.drop
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.layer.BasicLayerProcessor [BasicLayerProcessor])
(defclass [java_inherited_overloads] DropLayerProcessor [BasicLayerProcessor]
  (setv #^ BasicLayerProcessor LAYER_PROCESSOR None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return DropLayerProcessor.LAYER_PROCESSOR))
  (defn process [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.AllBinaryLayerManager [AllBinaryLayerManager])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (self.getList))
    (setv size (list_.size))
    (setv layerInterface None)
    (setv dropLayerInterface None)
    (for [index (range 0 size)]
      (setv layerInterface (get list_.objectArray index))
      (setv dropLayerInterface layerInterface)
      (setv layerInterface (dropLayerInterface.getDroppedLayer))
      (allBinaryLayerManager.append layerInterface))
    (list_.clear)
    None))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.AllBinaryLayerManager import AllBinaryLayerManager
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _DropLayerProcessor_LAYER_PROCESSOR []
  (return (DropLayerProcessor)))

(lazy_static DropLayerProcessor "LAYER_PROCESSOR" _DropLayerProcessor_LAYER_PROCESSOR)

