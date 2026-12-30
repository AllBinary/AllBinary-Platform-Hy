; Generated Code Do Not Modify
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AndroidResources []
  (setv #^ AndroidResources instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.testgamedemo.R [R])
    (setv self.drawable (R.drawable))
    (setv self.id (R.id))
    (setv self.layout (R.layout))
    (setv self.raw (R.raw))
    (setv self.string (R.string))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AndroidResources.instance)))

; from org.allbinary.game.testgamedemo.R import R
(defn _AndroidResources_instance []
  (return (AndroidResources)))

(lazy_static AndroidResources "instance" _AndroidResources_instance)

