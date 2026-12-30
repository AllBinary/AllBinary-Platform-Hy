; Generated Code Do Not Modify
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.input.AndroidKeyFactory [AndroidKeyFactory])
(defclass [java_inherited_overloads] AndroidAPI1KeyFactory [AndroidKeyFactory]
  (setv #^ object instance None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is AndroidAPI1KeyFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv AndroidAPI1KeyFactory.instance (AndroidAPI1KeyFactory)))
    (return AndroidAPI1KeyFactory.instance))
  (defn __init__ [self]
    (. (super) (__init__))
    None))

; from org.allbinary.logic.NullUtil import NullUtil
(defn _AndroidAPI1KeyFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static AndroidAPI1KeyFactory "instance" _AndroidAPI1KeyFactory_instance)

