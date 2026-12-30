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
; package org.allbinary.media.image.comparison
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.cache.CacheableInterface [CacheableInterface])
(defclass ImageComparisonResultFrameCacheable [CacheableInterface]
  (defn _init_fields [self]
    (when (not-in "frame" (vars self))
      (setv self.frame None))
    (when (not-in "imageComparisonResult" (vars self))
      (setv self.imageComparisonResult None))
    None)
  (defn __init__ [self #^ ImageComparisonResult imageComparisonResult #^ int frame]
    (__class__._init_fields self)
    (self.setImageComparisonResult imageComparisonResult)
    (setv self.frame frame)
    None)
  (defn getKey [self]
    (return self.frame))
  (defn getFrame [self]
    (return self.frame))
  (defn setFrame [self #^ int frame]
    (setv self.frame frame)
    None)
  (defn getImageComparisonResult [self]
    (return self.imageComparisonResult))
  (defn setImageComparisonResult [self #^ ImageComparisonResult imageComparisonResult]
    (setv self.imageComparisonResult imageComparisonResult)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type self))))
    (stringBuffer.append " Frame: ")
    (stringBuffer.appendlong (self.getFrame))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker

