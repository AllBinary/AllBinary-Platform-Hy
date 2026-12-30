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
; package org.allbinary.media.image.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
(defclass IIOImageCacheable [CacheableInterface]
  (defn _init_fields [self]
    (when (not-in "key" (vars self))
      (setv self.key None))
    (when (not-in "iioImage" (vars self))
      (setv self.iioImage None))
    None)
  (defn __init__ [self #^ str key]
    (__class__._init_fields self)
    (setv self.key key)
    None)
  (defn getKey [self]
    (return self.key))
  (defn setBufferedImage [self #^ BufferedImage bufferedImage]
    (self.setIioImage (IIOImage bufferedImage None None))
    None)
  (defn getIioImage [self]
    (return self.iioImage))
  (defn setIioImage [self #^ IIOImage iioImage]
    (setv self.iioImage iioImage)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))))
    (stringBuffer.append " Reusable IIOImage")
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.awt.image.BufferedImage import BufferedImage
; from javax.imageio.IIOImage import IIOImage
; from org.allbinary.logic.string.StringMaker import StringMaker

