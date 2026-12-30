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
; package org.allbinary.game.layer.weapon
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass WeaponLayerArrayLayerCircularStaticPool []
  (setv #^ WeaponLayerArrayLayerCircularStaticPool instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (setv self.MAX 5)
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance self.MAX))
    (setv self.WEAPONLAYER_ARRAY (* [None] (- (& (+ (* self.MAX 2) 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.TWO_WEAPONLAYER_ARRAY (* [None] self.MAX))
    (setv self.THREE_WEAPONLAYER_ARRAY (* [None] self.MAX))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return WeaponLayerArrayLayerCircularStaticPool.instance))
  (defn init [self]
    (for [index (range 0 self.MAX)]
      (setv (get self.WEAPONLAYER_ARRAY index) (* [None] 1))
      (setv (get self.TWO_WEAPONLAYER_ARRAY index) (* [None] 2))
      (setv (get self.THREE_WEAPONLAYER_ARRAY index) (* [None] 3)))
    (setv self.WEAPONLAYER_ARRAY self.WEAPONLAYER_ARRAY)
    (setv self.TWO_WEAPONLAYER_ARRAY self.TWO_WEAPONLAYER_ARRAY)
    (setv self.THREE_WEAPONLAYER_ARRAY self.THREE_WEAPONLAYER_ARRAY)
    None)
  (defn getWeaponLayerArrays [self #^ int size]
    (cond
      (= size 1)
        (return self.WEAPONLAYER_ARRAY)
      (= size 2)
        (return self.TWO_WEAPONLAYER_ARRAY)
      (= size 3)
        (return self.THREE_WEAPONLAYER_ARRAY))
    (raise (RuntimeError)))
  (defn getInstanceArray [self #^ int size]
    (setv weaponLayerArray (get (self.getWeaponLayerArrays size) (self.circularIndexUtil.getIndex)))
    (self.circularIndexUtil.next)
    (return weaponLayerArray)))

; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil
(defn _WeaponLayerArrayLayerCircularStaticPool_instance []
  (return (WeaponLayerArrayLayerCircularStaticPool)))

(lazy_static WeaponLayerArrayLayerCircularStaticPool "instance" _WeaponLayerArrayLayerCircularStaticPool_instance)

