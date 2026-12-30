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
; package org.allbinary.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicLayerProcessor []
  (setv #^ BasicLayerProcessor NULL_LAYER_PROCESSOR None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.list_ (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn add [self #^ AllBinaryLayer layerInterface]
    (when (not (self.list_.contains layerInterface))
      (self.list_.add layerInterface))
    None)
  (defn process [self #^ AllBinaryLayerManager allBinaryLayerManager]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (raise (Exception (. (CommonStrings.getInstance) NOT_IMPLEMENTED))))
  (defn getList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _BasicLayerProcessor_NULL_LAYER_PROCESSOR []
  (return (BasicLayerProcessor)))

(lazy_static BasicLayerProcessor "NULL_LAYER_PROCESSOR" _BasicLayerProcessor_NULL_LAYER_PROCESSOR)

