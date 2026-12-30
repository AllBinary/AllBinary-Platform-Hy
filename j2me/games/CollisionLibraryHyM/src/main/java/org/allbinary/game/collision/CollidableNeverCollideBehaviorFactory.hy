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
; package org.allbinary.game.collision
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.collision.CollidableBaseBehaviorFactory [CollidableBaseBehaviorFactory])
(defclass [java_inherited_overloads] CollidableNeverCollideBehaviorFactory [CollidableBaseBehaviorFactory]
  (setv #^ CollidableNeverCollideBehaviorFactory instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "instance" None))
    None)
  (defn _init_fields [self]
    (setv self.instance (CollidableNeverCollideBehavior False))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return CollidableNeverCollideBehaviorFactory.instanceC))
  (defn createBehavior [self]
    (return self.instance)))

(import org.allbinary.game.collision.CollidableNeverCollideBehavior [CollidableNeverCollideBehavior])
(defn _CollidableNeverCollideBehaviorFactory_instanceC []
  (return (CollidableNeverCollideBehaviorFactory)))

(lazy_static CollidableNeverCollideBehaviorFactory "instanceC" _CollidableNeverCollideBehaviorFactory_instanceC)

