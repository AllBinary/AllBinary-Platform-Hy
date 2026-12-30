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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory [PickedUpLayerInterfaceFactory])
(import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryInterface [CountedPickedUpLayerInterfaceFactoryInterface])
(defclass [java_inherited_overloads] CountedPickedUpLayerInterfaceFactory [#* (java_bases PickedUpLayerInterfaceFactory CountedPickedUpLayerInterfaceFactoryInterface)]
  (setv #^ CountedPickedUpLayerInterfaceFactory NULL_COUNTED_PICKUP_LAYER_FACTORY None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "id" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "id" (vars self))
      (setv self.id 0))
    None)
  (defn __init__ [self #^ PickedUpLayerType pickeUpLayerType #^ IconLayer iconLayer #^ Animation animationInterface]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactoryPool [CountedPickedUpLayerInterfaceFactoryPool])
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ pickeUpLayerType iconLayer animationInterface))
    (__class__._init_fields self)
    (setv list_ (. (CountedPickedUpLayerInterfaceFactoryPool.getInstance) (getList)))
    (setv self.id (list_.size))
    (list_.add self)
    None)
  (defn getNextInstance [self #^ (get ABHashtable #(object object)) hashtable #^ int x #^ int y #^ int z]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (raise (Exception (. (CommonStrings.getInstance) NOT_IMPLEMENTED))))
  (defn getTotal [self]
    (return (- 1)))
  (defn getId [self]
    (return self.id)))

; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY []
  (import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory [PickedUpLayerTypeFactory])
  (import org.allbinary.game.layer.pickup.IconLayer [IconLayer])
  (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
  (return (CountedPickedUpLayerInterfaceFactory (. (PickedUpLayerTypeFactory.getInstance) NONE) IconLayer.NULL_ICON_LAYER (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))))

(lazy_static CountedPickedUpLayerInterfaceFactory "NULL_COUNTED_PICKUP_LAYER_FACTORY" _CountedPickedUpLayerInterfaceFactory_NULL_COUNTED_PICKUP_LAYER_FACTORY)

