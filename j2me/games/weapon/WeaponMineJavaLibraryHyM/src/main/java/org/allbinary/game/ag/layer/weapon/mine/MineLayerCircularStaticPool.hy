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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MineLayerCircularStaticPool []
  (setv #^ WeaponLayerCircularPool WEAPON_LAYER_CIRCULAR_STATIC_POOL None)
  (defn [staticmethod] init [viewPositionFactoryInterface]
    (import org.allbinary.game.ag.layer.weapon.mine.MineCountedPickedUpLayerInterfaceFactory [MineCountedPickedUpLayerInterfaceFactory])
    (import org.allbinary.game.ag.layer.weapon.mine.MineLayerFactory [MineLayerFactory])
    (import org.allbinary.view.ViewPositionFactoryInterface [ViewPositionFactoryInterface])
    (MineCountedPickedUpLayerInterfaceFactory.init)
    (MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL.initAllBinaryLayerCircularPool (MineLayerFactory viewPositionFactoryInterface) 20)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.game.layer.weapon.WeaponLayerCircularPool [WeaponLayerCircularPool])
    (return MineLayerCircularStaticPool.WEAPON_LAYER_CIRCULAR_STATIC_POOL)))

; from org.allbinary.game.layer.weapon.WeaponLayerCircularPool import WeaponLayerCircularPool
; from org.allbinary.view.ViewPositionFactoryInterface import ViewPositionFactoryInterface
(defn _MineLayerCircularStaticPool_WEAPON_LAYER_CIRCULAR_STATIC_POOL []
  (import org.allbinary.game.layer.weapon.WeaponLayerCircularPool [WeaponLayerCircularPool])
  (return (WeaponLayerCircularPool)))

(lazy_static MineLayerCircularStaticPool "WEAPON_LAYER_CIRCULAR_STATIC_POOL" _MineLayerCircularStaticPool_WEAPON_LAYER_CIRCULAR_STATIC_POOL)

