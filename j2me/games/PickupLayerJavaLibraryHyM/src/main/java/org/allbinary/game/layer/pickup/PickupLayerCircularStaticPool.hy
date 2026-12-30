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
(import org.allbinary.layer.AllBinaryLayerCircularPool [AllBinaryLayerCircularPool])
(defclass [java_inherited_overloads] PickupLayerCircularStaticPool [AllBinaryLayerCircularPool]
  (setv #^ PickupLayerCircularStaticPool SINGLETON None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return PickupLayerCircularStaticPool.SINGLETON))
  (defn getInstanceXYZ [self #^ PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface #^ int x #^ int y #^ int z]
    (setv pickupLayer (self.getNextInstance))
    (pickupLayer.initXYZ x y z)
    (pickupLayer.init pickedUpLayerInterfaceFactoryInterface (pickedUpLayerInterfaceFactoryInterface.getAnimationInterface))
    (return pickupLayer)))

(defn _PickupLayerCircularStaticPool_SINGLETON []
  (return (PickupLayerCircularStaticPool)))

(lazy_static PickupLayerCircularStaticPool "SINGLETON" _PickupLayerCircularStaticPool_SINGLETON)

