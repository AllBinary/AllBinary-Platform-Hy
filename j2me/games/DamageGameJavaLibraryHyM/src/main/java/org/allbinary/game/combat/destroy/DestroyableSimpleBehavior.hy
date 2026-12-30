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
; package org.allbinary.game.combat.destroy
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.combat.destroy.DestroyableBaseBehavior [DestroyableBaseBehavior])
(defclass [java_inherited_overloads] DestroyableSimpleBehavior [DestroyableBaseBehavior]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "ownerLayer" None))
    (. (vars self) (setdefault "destroyed" False))
    None)
  (defn _init_fields [self]
    (when (not-in "ownerLayer" (vars self))
      (setv self.ownerLayer None))
    (setv self.destroyed False)
    None)
  (defn __init__ [self #^ CollidableCompositeLayer ownerLayer]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.CollidableCompositeLayer [CollidableCompositeLayer])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.ownerLayer ownerLayer)
    None)
  (defn isDestroyed [self]
    (return self.destroyed))
  (defn setDestroyed [self #^ bool destroyed]
    (import org.allbinary.game.combat.destroy.DestroyedLayerProcessor [DestroyedLayerProcessor])
    (setv self.destroyed destroyed)
    (when (java_predicate self "isDestroyed")
      (. (DestroyedLayerProcessor.getInstance) (add self.ownerLayer)))
    None))

; from org.allbinary.game.layer.CollidableCompositeLayer import CollidableCompositeLayer

