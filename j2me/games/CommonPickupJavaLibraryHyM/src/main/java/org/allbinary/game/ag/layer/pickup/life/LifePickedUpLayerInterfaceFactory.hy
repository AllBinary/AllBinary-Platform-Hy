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
; package org.allbinary.game.ag.layer.pickup.life
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory [PickedUpLayerInterfaceFactory])
(import org.allbinary.game.layer.pickup.PickupProcessorInterface [PickupProcessorInterface])
(defclass [java_inherited_overloads] LifePickedUpLayerInterfaceFactory [#* (java_bases PickedUpLayerInterfaceFactory PickupProcessorInterface)]
  (setv #^ PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "pool" None))
    None)
  (defn _init_fields [self]
    (setv self.pool (LifeLayerCircularStaticPool (LifeLayerFactory) 1))
    None)
  (defn [staticmethod] init []
    (setv LifePickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface (LifePickedUpLayerInterfaceFactory))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.game.ag.layer.pickup.life.LifeResources [LifeResources])
    (import org.allbinary.game.ag.layer.pickup.life.LifeResources [LifeResources])
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.game.layer.pickup.IconLayerFactory [IconLayerFactory])
    (import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory [PickedUpLayerTypeFactory])
    (. (super) (__init__ (. (PickedUpLayerTypeFactory.getInstance) LIFE) (IconLayerFactory.getInstance (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get (. (LifeResources.getInstance) RESOURCE)) (getInstance 0)) 10 10) (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get (. (LifeResources.getInstance) RESOURCE)) (getInstance 0))))
    (__class__._init_fields self)
    None)
  (defn getTotal [self]
    (return 1))
  (defn [staticmethod] getInstance []
    (import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
    (return LifePickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface))
  (defn process [self #^ AllBinaryLayer sourceLayerInterface]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (self.pool.visit sourceLayerInterface)
    None))

; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory import CountedPickedUpLayerInterfaceFactory
; from org.allbinary.game.layer.pickup.IconLayerFactory import IconLayerFactory
; from org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface import PickedUpLayerInterfaceFactoryInterface
; from org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory import PickedUpLayerTypeFactory
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
(import org.allbinary.game.ag.layer.pickup.life.LifeLayerCircularStaticPool [LifeLayerCircularStaticPool])
(import org.allbinary.game.ag.layer.pickup.life.LifeLayerFactory [LifeLayerFactory])
(defn _LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface []
  (import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
  (import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
  (return CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY))

(lazy_static LifePickedUpLayerInterfaceFactory "pickedUpLayerInterfaceFactoryInterface" _LifePickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface)

