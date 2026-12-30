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
; package org.allbinary.media.image.comparison.pixel
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
(defclass PixelDelta [CacheableInterface]
  (defn _init_fields [self]
    (when (not-in "point" (vars self))
      (setv self.point None))
    (when (not-in "colorDelta" (vars self))
      (setv self.colorDelta None))
    (when (not-in "key" (vars self))
      (setv self.key None))
    None)
  (defn __init__ [self #^ GPoint point #^ ColorDelta colorDelta]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.media.image.comparison.color.ColorDelta [ColorDelta])
    (__class__._init_fields self)
    (self.setPoint point)
    (self.setColorDelta colorDelta)
    (setv self.key (PixelDelta.getKey_j2 (self.getPoint) (self.getColorDelta)))
    None)
  (defn getKey_j0 [self]
    (return self.key))
  (defn [staticmethod] getKey_j2 [#^ GPoint point #^ ColorDelta colorDelta]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.media.image.comparison.color.ColorDelta [ColorDelta])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (return (str (. (StringMaker) (appendint (int (. (TsUtil.getInstance) (hashCode point)))) (append (. (CommonSeps.getInstance) UNDERSCORE)) (append (str (colorDelta.getKey)))))))
  (defn getKey [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getKey_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getKey #* args))))
  (defn getPoint [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return self.point))
  (defn setPoint [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv self.point point)
    None)
  (defn getColorDelta [self]
    (import org.allbinary.media.image.comparison.color.ColorDelta [ColorDelta])
    (return self.colorDelta))
  (defn setColorDelta [self #^ ColorDelta colorDelta]
    (import org.allbinary.media.image.comparison.color.ColorDelta [ColorDelta])
    (setv self.colorDelta colorDelta)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (return (str (. (StringMaker) (append "PixelDelta: Point: ") (append (str self.point)) (append (. (CommonSeps.getInstance) SPACE)) (append (str self.colorDelta))))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.media.image.comparison.color.ColorDelta import ColorDelta
; from org.allbinary.string.CommonSeps import CommonSeps

