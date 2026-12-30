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
; package org.allbinary.game.combat.damage
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass DamageUtil []
  (setv #^ DamageUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.COLLIDE "collide")
    None)
  (defn [staticmethod] getInstance []
    (return DamageUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn process [self #^ DamageableInterface damageableInterface #^ DamageableInterface damageableInterface2]
    (damageableInterface.damage (damageableInterface2.getDamage 0) 0)
    None)
  (defn debugDamage [self #^ CollidableCompositeLayer collidableInterfaceCompositeInterface1 #^ CollidableCompositeLayer collidableInterfaceCompositeInterface]
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer [CollidableDestroyableDamageableLayer])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv collidableDestroyableDamageableLayer collidableInterfaceCompositeInterface)
    (setv damage (collidableDestroyableDamageableLayer.getDamage 0))
    (when (> damage 20000)
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Collision ")
      (stringBuffer.append (str collidableInterfaceCompositeInterface1))
      (stringBuffer.append " with: ")
      (stringBuffer.append (str collidableInterfaceCompositeInterface))
      (stringBuffer.append " damage: ")
      (stringBuffer.appendint damage)
      (self.logUtil.putF (str stringBuffer) collidableInterfaceCompositeInterface1 self.COLLIDE))
    None))

; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer
; from org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer import CollidableDestroyableDamageableLayer
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _DamageUtil_instance []
  (return (DamageUtil)))

(lazy_static DamageUtil "instance" _DamageUtil_instance)

