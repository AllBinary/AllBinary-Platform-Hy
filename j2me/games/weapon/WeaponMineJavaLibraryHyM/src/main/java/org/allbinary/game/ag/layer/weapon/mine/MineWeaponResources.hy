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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.layer.resources.BasicGameResources [BasicGameResources])
(defclass [java_inherited_overloads] MineWeaponResources [BasicGameResources]
  (setv #^ object instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "DROP_TEXT_RESOURCE" None))
    (. (vars self) (setdefault "DROP_RESOURCE" None))
    (. (vars self) (setdefault "DROP_ICON_RESOURCE" None))
    None)
  (defn _init_fields [self]
    (setv self.DROP_TEXT_RESOURCE "/mine_drop_text_20_by_20.png")
    (setv self.DROP_RESOURCE "/mine_drop_20_by_20.png")
    (setv self.DROP_ICON_RESOURCE "/mine_drop_icon_20_by_20.png")
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is MineWeaponResources.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv MineWeaponResources.instance (MineWeaponResources)))
    (return MineWeaponResources.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv ROOT "/mine")
    (setv SMALL "_20_by_20.png")
    (setv MEDIUM SMALL)
    (setv SIZE_FOUR SMALL)
    (setv SIZE_FIVE SMALL)
    (setv SIZE_SIX SMALL)
    (setv SIZE [SMALL MEDIUM SIZE_FOUR SIZE_FIVE SIZE_SIX])
    (java_super_call (super) "init" ROOT SIZE)
    None))

; from org.allbinary.logic.NullUtil import NullUtil
(defn _MineWeaponResources_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static MineWeaponResources "instance" _MineWeaponResources_instance)

