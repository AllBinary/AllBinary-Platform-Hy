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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.combat.destroy.DestroyableInterface [DestroyableInterface])
(defclass DestroyableBaseBehavior [DestroyableInterface]
  (setv #^ DestroyableBaseBehavior instance None)
  (defn [staticmethod] getInstance []
    (return DestroyableBaseBehavior.instance))
  (defn getName [self]
    (return (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self)))))
  (defn isDestroyed [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (raise (Exception (. (CommonStrings.getInstance) NOT_IMPLEMENTED))))
  (defn setDestroyed [self #^ bool destroyed]
    None))

; from org.allbinary.string.CommonStrings import CommonStrings
(defn _DestroyableBaseBehavior_instance []
  (return (DestroyableBaseBehavior)))

(lazy_static DestroyableBaseBehavior "instance" _DestroyableBaseBehavior_instance)

