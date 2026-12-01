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
    (when (= PickupBehavior.NULL_PICKUP_BEHAVIOR (. (NullUtil.getInstance) NULL_OBJECT))
      (setv PickupBehavior.NULL_PICKUP_BEHAVIOR (PickupBehavior (CollidableCompositeLayer.getNullInstance) 0)))
    (return PickupBehavior.NULL_PICKUP_BEHAVIOR))
  (defn __init__ [self ownerLayerInterface countedIndex]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (__class__._init_fields self)
    (setv self.ownerLayerInterface ownerLayerInterface)
    (setv self.countedIndex countedIndex)
    None)
  (defn doPickup [self pickupProcessorInterface]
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
  (defn doPickupLayer [self pickupLayerInterface]
    (import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory [PickedUpLayerTypeFactory])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv pickedUpLayerInterfaceFactoryInterface (pickupLayerInterface.getPickedUpLayerInterfaceFactoryInterface))
      (setv pickedUpLayerType (pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType))
      (setv pickedUpLayerTypeFactory (PickedUpLayerTypeFactory.getInstance))
      (cond
        (or (= pickedUpLayerType pickedUpLayerTypeFactory.BEAM) (= pickedUpLayerType pickedUpLayerTypeFactory.MINE) (= pickedUpLayerType pickedUpLayerTypeFactory.PROJECTILE) (= pickedUpLayerType pickedUpLayerTypeFactory.ENHANCEMENT))
          (self.add pickedUpLayerInterfaceFactoryInterface)
        (= (pickedUpLayerInterfaceFactoryInterface.getPickedUpLayerType) pickedUpLayerTypeFactory.PART)
          (do
            (setv collidableDestroyableDamageableLayer self.ownerLayerInterface)
            (collidableDestroyableDamageableLayer.addPart pickedUpLayerInterfaceFactoryInterface))
        (= pickedUpLayerType pickedUpLayerTypeFactory.NONE)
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
  (defn add [self countedPickedUpLayerInterfaceFactoryInterface]
    (setv partIndex (+ (countedPickedUpLayerInterfaceFactoryInterface.getId) self.countedIndex))
    (self.addAt countedPickedUpLayerInterfaceFactoryInterface partIndex)
    None)
  (defn addAt [self countedPickedUpLayerInterfaceFactoryInterface partIndex]
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.game.part.CountedLayerInterfaceFactoryPart [CountedLayerInterfaceFactoryPart])
    (setv collidableDestroyableDamageableLayer self.ownerLayerInterface)
    (setv countedLayerInterfaceFactory (get (collidableDestroyableDamageableLayer.getPartInterfaceArray) partIndex))
    (countedLayerInterfaceFactory.setTotal (+ (countedLayerInterfaceFactory.getTotal) (countedPickedUpLayerInterfaceFactoryInterface.getTotal)))
    None)
  (defn getFirstAvailableCountedLayerInterfaceFactory [self pickedUpLayerTypeArray]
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
      (while (>= (setx index2 (- index2 1)) 0)
        (when (= (countedPickedUpLayerInterfaceFactory.getPickedUpLayerType) (get pickedUpLayerTypeArray index2))
          (when (> (nextCountedLayerInterfaceFactory.getTotal) 0)
            (return nextCountedLayerInterfaceFactory)))))
    (return CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY))
  (defn getCountedLayerInterfaceFactoryForSlot [self slotIndex]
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
          (+= currentSlot 1))))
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

