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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SmallBasicColorCacheFactory []
  (setv #^ SmallBasicColorCacheFactory instance None)
  (defn _init_fields [self]
    (setv self.SIZE 255)
    (setv self.INDEX_TO_COLOR (* [0] self.SIZE))
    (setv self.BASIC_COLOR_ARRAY (* [None] self.SIZE))
    (setv self.colorIndex 0)
    None)
  (defn [staticmethod] getInstance []
    (return SmallBasicColorCacheFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn add [self #^ BasicColor basicDefaultColor]
    (setv (get self.BASIC_COLOR_ARRAY self.colorIndex) basicDefaultColor)
    (self.INDEX_TO_COLOR.__setitem__ self.colorIndex (int basicDefaultColor))
    (setv self.colorIndex (if (!= self.colorIndex 2147483647) (+ self.colorIndex 1) (- 2147483648)))
    None)
  (defn getAndOrCreate [self #^ int colorAsInt]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv basicColor None)
    (for [index (range 0 self.SIZE)]
      (when (= (get self.INDEX_TO_COLOR index) colorAsInt)
        (return (get self.BASIC_COLOR_ARRAY index))))
    (setv ALPHA_MASK (- 0xff000000 0x100000000))
    (setv basicColor (. (BasicColorFactory.getInstance) (createInstanceAN (& colorAsInt ALPHA_MASK) (& colorAsInt 0x00ffffff) (. (StringUtil.getInstance) EMPTY_STRING))))
    (self.add basicColor)
    (return basicColor)))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _SmallBasicColorCacheFactory_instance []
  (return (SmallBasicColorCacheFactory)))

(lazy_static SmallBasicColorCacheFactory "instance" _SmallBasicColorCacheFactory_instance)

