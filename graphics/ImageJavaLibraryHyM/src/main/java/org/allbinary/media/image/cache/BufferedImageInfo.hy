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
; package org.allbinary.media.image.cache
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass BufferedImageInfo []
  (defn _init_fields [self]
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    (when (not-in "type_" (vars self))
      (setv self.type_ 0))
    None)
  (defn __init__ [self #^ int width #^ int height #^ int type_]
    (__class__._init_fields self)
    (setv self.width width)
    (setv self.height height)
    (setv self.type_ type_)
    None)
  (defn getWidth [self]
    (return self.width))
  (defn setWidth [self #^ int width]
    (setv self.width width)
    None)
  (defn getHeight [self]
    (return self.height))
  (defn setHeight [self #^ int height]
    (setv self.height height)
    None)
  (defn getType [self]
    (return self.type_))
  (defn setType [self #^ int type_]
    (setv self.type_ type_)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv commonLabels (CommonLabels.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "BufferedImageInfo -")
    (stringBuffer.append commonLabels.WIDTH_LABEL)
    (stringBuffer.appendint (self.getWidth))
    (stringBuffer.append commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint (self.getHeight))
    (stringBuffer.append " Type: ")
    (stringBuffer.appendint (self.getType))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels

