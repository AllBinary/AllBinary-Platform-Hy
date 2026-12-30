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
; package org.allbinary.media.image.comparison.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
(defclass ColorDelta [CacheableInterface]
  (defn _init_fields [self]
    (when (not-in "rgb1" (vars self))
      (setv self.rgb1 0))
    (when (not-in "rgb2" (vars self))
      (setv self.rgb2 0))
    (when (not-in "key" (vars self))
      (setv self.key None))
    None)
  (defn __init__ [self #^ int rgb1 #^ int rgb2]
    (__class__._init_fields self)
    (self.setRgb1 rgb1)
    (self.setRgb2 rgb2)
    (setv self.key (ColorDelta.getKey_j2 rgb1 rgb2))
    None)
  (defn getKey_j0 [self]
    (return self.key))
  (defn [staticmethod] getKey_j2 [#^ int rgb1 #^ int rgb2]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (return (str (. (StringMaker) (append (java_str rgb1)) (append (. (CommonSeps.getInstance) UNDERSCORE)) (append (java_str rgb2))))))
  (defn getKey [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getKey_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getKey #* args))))
  (defn getRgb1 [self]
    (return self.rgb1))
  (defn setRgb1 [self #^ int rgb1]
    (setv self.rgb1 rgb1)
    None)
  (defn getRgb2 [self]
    (return self.rgb2))
  (defn setRgb2 [self #^ int rgb2]
    (setv self.rgb2 rgb2)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (str (. (StringMaker) (append "ColorDelta: ") (append (. (StringUtil.getInstance) (toString (self.getKey)))) (append " RGB1: ") (appendint (self.getRgb1)) (append " RGB2: ") (appendint (self.getRgb2))))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps

