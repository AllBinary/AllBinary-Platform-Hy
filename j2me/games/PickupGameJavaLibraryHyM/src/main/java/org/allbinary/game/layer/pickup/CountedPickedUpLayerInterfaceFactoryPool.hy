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
; package org.allbinary.game.layer.pickup
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CountedPickedUpLayerInterfaceFactoryPool []
  (setv #^ CountedPickedUpLayerInterfaceFactoryPool SINGLETON None)
  (defn _init_fields [self]
    (when (not-in "list_" (vars self))
      (setv self.list_ None))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.list_ (BasicArrayListD))
    None)
  (defn getList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_))
  (defn [staticmethod] getInstance []
    (return CountedPickedUpLayerInterfaceFactoryPool.SINGLETON))
  (defn [staticmethod] init []
    (setv CountedPickedUpLayerInterfaceFactoryPool.SINGLETON (CountedPickedUpLayerInterfaceFactoryPool))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _CountedPickedUpLayerInterfaceFactoryPool_SINGLETON []
  (return (CountedPickedUpLayerInterfaceFactoryPool)))

(lazy_static CountedPickedUpLayerInterfaceFactoryPool "SINGLETON" _CountedPickedUpLayerInterfaceFactoryPool_SINGLETON)

