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
; package org.allbinary.graphics.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
(defclass ColorCacheable [CacheableInterface]
  (defn _init_fields [self]
    (when (not-in "key" (vars self))
      (setv self.key None))
    (when (not-in "color" (vars self))
      (setv self.color None))
    None)
  (defn __init__ [self #^ object key]
    (__class__._init_fields self)
    (setv self.key key)
    (setv self.color (Color (int key)))
    None)
  (defn getKey [self]
    (return self.key))
  (defn getColor [self]
    (return self.color))
  (defn setColor [self #^ Color color]
    (setv self.color color)
    None))

; from java.awt.Color import Color

