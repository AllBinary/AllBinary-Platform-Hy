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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.pickup.PickupBehaviorInterface [PickupBehaviorInterface])
(defclass PickupBehavior [PickupBehaviorInterface]
  (setv #^ object NULL_PICKUP_BEHAVIOR None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "countedIndex" (vars self))
      (setv self.countedIndex 0))
    (when (not-in "ownerLayerInterface" (vars self))
      (setv self.ownerLayerInterface None))
    None)
  (defn [staticmethod] getNullInstance []
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is PickupBehavior.NULL_PICKUP_BEHAVIOR (. (NullUtil.getInstance) NULL_OBJECT))
      (setv PickupBehavior.NULL_PICKUP_BEHAVIOR (PickupBehavior (CollidableCompositeLayer.getNullInstance) 0)))
    (return PickupBehavior.NULL_PICKUP_BEHAVIOR))
  (defn __init__ [self #^ CollidableCompositeLayer ownerLayerInterface #^ int countedIndex]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (__class__._init_fields self)
    (setv self.ownerLayerInterface ownerLayerInterface)
    (setv self.countedIndex countedIndex)
    None)
  (defn doPickup [self #^ PickupProcessorInterface pickupProcessorInterface]
    (import org.allbinary.game.health.HealthInterfaceCompositeInterface [HealthInterfaceCompositeInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv healthInterfaceCompositeInterface self.ownerLayerInterface)
      (when (java_predicate (healthInterfaceCompositeInterface.getHealthInterface) "isAlive")
        (pickupProcessorInterface.process self.ownerLayerInterface))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "doPickup" e)))
    None)
  (defn doPickupLayer [self #^ PickedUpLayerInterface pickupLayerInterface]
    (import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory [PickedUpLayerTypeFactory])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv pickedUpLayerInterfaceFactoryInterface (pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface))
      (setv pickedUpLayerType (pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType))
      (setv pickedUpLayerTypeFactory (PickedUpLayerTypeFactory.getInstance))
      (cond
        (or (is pickedUpLayerType pickedUpLayerTypeFactory.BEAM) (is pickedUpLayerType pickedUpLayerTypeFactory.MINE) (is pickedUpLayerType pickedUpLayerTypeFactory.PROJECTILE) (is pickedUpLayerType pickedUpLayerTypeFactory.ENHANCEMENT))
          (self.add pickedUpLayerInterfaceFactoryInterface)
        (is (pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType) pickedUpLayerTypeFactory.PART)
          (do
            (setv collidableDestroyableDamageableLayer self.ownerLayerInterface)
            (collidableDestroyableDamageableLayer.addPart pickedUpLayerInterfaceFactoryInterface))
        (is pickedUpLayerType pickedUpLayerTypeFactory.NONE)
          None
        True
          (do
            (setv pickupProcessorInterface pickedUpLayerInterfaceFactoryInterface)
            (self.doPickup pickupProcessorInterface)))
      (pickupLayerInterface.setPickedUp)
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (PreLogUtil.putOE commonStrings.EXCEPTION self "doPickup" e)))
    None)
  (defn add [self #^ CountedPickedUpLayerInterfaceFactoryInterface countedPickedUpLayerInterfaceFactoryInterface]
    (setv partIndex (+ (countedPickedUpLayerInterfaceFactoryInterface.getId) self.countedIndex))
    (self.addAt countedPickedUpLayerInterfaceFactoryInterface partIndex)
    None)
  (defn addAt [self #^ CountedPickedUpLayerInterfaceFactoryInterface countedPickedUpLayerInterfaceFactoryInterface #^ int partIndex]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.game.part.CountedLayerInterfaceFactoryPart [CountedLayerInterfaceFactoryPart])
    (setv collidableDestroyableDamageableLayer self.ownerLayerInterface)
    (setv countedLayerInterfaceFactory (get (collidableDestroyableDamageableLayer.getPartInterfaceArray) partIndex))
    (countedLayerInterfaceFactory.setTotal (+ (countedLayerInterfaceFactory.getTotal) (countedPickedUpLayerInterfaceFactoryInterface.getTotal)))
    None)
  (defn getFirstAvailableCountedLayerInterfaceFactory [self #^ (get list PickedUpLayerType) pickedUpLayerTypeArray]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.game.part.CountedLayerInterfaceFactoryPart [CountedLayerInterfaceFactoryPart])
    (import org.allbinary.game.part.PartInterface [PartInterface])
    (setv collidableDestroyableDamageableLayer self.ownerLayerInterface)
    (setv partInterfaceArray (collidableDestroyableDamageableLayer.getPartInterfaceArray))
    (setv size (len partInterfaceArray))
    (setv nextCountedLayerInterfaceFactory None)
    (setv countedPickedUpLayerInterfaceFactory None)
    (for [index (range self.countedIndex size)]
      (setv nextCountedLayerInterfaceFactory (get (collidableDestroyableDamageableLayer.getPartInterfaceArray) index))
      (setv countedPickedUpLayerInterfaceFactory (nextCountedLayerInterfaceFactory.getCountedPickedUpLayerInterfaceFactory))
      (setv index2 (len pickedUpLayerTypeArray))
      (while (>= (setx index2 (if (> index2 (- 1073741823)) (- index2 1) (if (!= index2 (- 2147483648)) (- index2 1) 2147483647))) 0)
        (when (is (countedPickedUpLayerInterfaceFactory.getPickedUpLayerType) (get pickedUpLayerTypeArray index2))
          (when (> (nextCountedLayerInterfaceFactory.getTotal) 0)
            (return nextCountedLayerInterfaceFactory)))))
    (return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY))
  (defn getCountedLayerInterfaceFactoryForSlot [self #^ int slotIndex]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.game.part.CountedLayerInterfaceFactoryPart [CountedLayerInterfaceFactoryPart])
    (import org.allbinary.game.part.PartInterface [PartInterface])
    (setv currentSlot 0)
    (setv collidableDestroyableDamageableLayer self.ownerLayerInterface)
    (setv partInterfaceArray (collidableDestroyableDamageableLayer.getPartInterfaceArray))
    (setv size (len partInterfaceArray))
    (setv nextCountedLayerInterfaceFactory None)
    (for [index (range self.countedIndex size)]
      (setv nextCountedLayerInterfaceFactory (get (collidableDestroyableDamageableLayer.getPartInterfaceArray) index))
      (when (> (nextCountedLayerInterfaceFactory.getTotal) 0)
        (if (= currentSlot slotIndex)
          (return nextCountedLayerInterfaceFactory)
          (setv currentSlot (if (!= currentSlot 2147483647) (+ currentSlot 1) (- 2147483648))))))
    (return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY))
  (defn getCountedIndex [self]
    (return self.countedIndex)))

; from org.allbinary.game.health.HealthInterfaceCompositeInterface import HealthInterfaceCompositeInterface
; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.game.part.CountedLayerInterfaceFactoryPart import CountedLayerInterfaceFactoryPart
; from org.allbinary.game.part.PartInterface import PartInterface
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _PickupBehavior_NULL_PICKUP_BEHAVIOR []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static PickupBehavior "NULL_PICKUP_BEHAVIOR" _PickupBehavior_NULL_PICKUP_BEHAVIOR)

