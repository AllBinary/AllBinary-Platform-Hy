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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DropLayerFactory []
  (setv #^ DropLayerFactory DROP_LAYER_FACTORY None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.list_ (BasicArrayListD))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn clear [self]
    (self.list_.clear)
    None)
  (defn [staticmethod] getInstance []
    (return DropLayerFactory.DROP_LAYER_FACTORY))
  (defn getSize [self]
    (return (self.list_.size)))
  (defn getRandomInstance [self]
    (import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
    (return (self.basicArrayListUtil.getRandom self.list_)))
  (defn add [self #^ PickedUpLayerInterfaceFactoryInterface layerInterfaceFactoryInterface]
    (import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
    (self.list_.add layerInterfaceFactoryInterface)
    None)
  (defn getList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_)))

; from org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface import PickedUpLayerInterfaceFactoryInterface
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _DropLayerFactory_DROP_LAYER_FACTORY []
  (return (DropLayerFactory)))

(lazy_static DropLayerFactory "DROP_LAYER_FACTORY" _DropLayerFactory_DROP_LAYER_FACTORY)

