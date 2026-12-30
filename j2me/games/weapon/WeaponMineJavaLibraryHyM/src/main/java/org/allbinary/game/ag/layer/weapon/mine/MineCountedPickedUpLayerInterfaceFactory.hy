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
; package org.allbinary.game.ag.layer.weapon.mine
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory])
(defclass [java_inherited_overloads] MineCountedPickedUpLayerInterfaceFactory [CountedPickedUpLayerInterfaceFactory]
  (setv #^ PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "weaponLayerCircularStaticPool" None))
    (. (vars self) (setdefault "weaponProperties" None))
    (. (vars self) (setdefault "smallIntegerSingletonFactory" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.combat.weapon.WeaponProperties [WeaponProperties])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (setv self.weaponLayerCircularStaticPool (MineLayerCircularStaticPool.getInstance))
    (setv self.weaponProperties (WeaponProperties (- 1) (- 1) 0 8000 (- (% (+ (int 10) 32768) 65536) 32768)))
    (setv self.smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    None)
  (defn [staticmethod] init []
    (setv MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface (MineCountedPickedUpLayerInterfaceFactory))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources [MineWeaponResources])
    (import org.allbinary.game.ag.layer.weapon.mine.MineWeaponResources [MineWeaponResources])
    (import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory [FeaturedAnimationInterfaceFactoryInterfaceFactory])
    (import org.allbinary.game.layer.pickup.IconLayerFactory [IconLayerFactory])
    (import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory [PickedUpLayerTypeFactory])
    (. (super) (__init__ (. (PickedUpLayerTypeFactory.getInstance) MINE) (IconLayerFactory.getInstance (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get (. (MineWeaponResources.getInstance) DROP_ICON_RESOURCE)) (getInstance 0)) 10 10) (. (FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance) (get (. (MineWeaponResources.getInstance) DROP_RESOURCE)) (getInstance 0))))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
    (return MineCountedPickedUpLayerInterfaceFactory.pickedUpLayerInterfaceFactoryInterface))
  (defn getTotal [self]
    (return 3))
  (defn getNextInstance [self #^ (get ABHashtable #(object object)) hashtable #^ int x #^ int y #^ int z]
    (import org.allbinary.game.score.ScoreableInterface [ScoreableInterface])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv sourceLayerInterface (hashtable.get (self.smallIntegerSingletonFactory.getAt 0)))
    (setv angle (hashtable.get (self.smallIntegerSingletonFactory.getAt 1)))
    (setv scoreableInterface sourceLayerInterface)
    (return (self.weaponLayerCircularStaticPool.getInstanceWeaponLayer sourceLayerInterface x y z (int angle) 0 self.weaponProperties scoreableInterface))))

; from org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory import FeaturedAnimationInterfaceFactoryInterfaceFactory
; from org.allbinary.game.combat.weapon.WeaponProperties import WeaponProperties
; from org.allbinary.game.layer.pickup.IconLayerFactory import IconLayerFactory
; from org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface import PickedUpLayerInterfaceFactoryInterface
; from org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory import PickedUpLayerTypeFactory
; from org.allbinary.game.layer.weapon.WeaponLayerCircularPool import WeaponLayerCircularPool
; from org.allbinary.game.score.ScoreableInterface import ScoreableInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.util.ABHashtable import ABHashtable
(import org.allbinary.game.ag.layer.weapon.mine.MineLayerCircularStaticPool [MineLayerCircularStaticPool])
(defn _MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface []
  (import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface [PickedUpLayerInterfaceFactoryInterface])
  (return CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY))

(lazy_static MineCountedPickedUpLayerInterfaceFactory "pickedUpLayerInterfaceFactoryInterface" _MineCountedPickedUpLayerInterfaceFactory_pickedUpLayerInterfaceFactoryInterface)

