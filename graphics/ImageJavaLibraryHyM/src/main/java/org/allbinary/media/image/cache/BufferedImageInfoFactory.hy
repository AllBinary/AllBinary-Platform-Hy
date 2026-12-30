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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BufferedImageInfoFactory []
  (setv #^ HashMap hashMap None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ int width #^ int height #^ int type_]
    (import org.allbinary.media.image.cache.BufferedImageInfo [BufferedImageInfo])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringbuffer (StringMaker))
    (stringbuffer.appendint width)
    (stringbuffer.appendint height)
    (stringbuffer.appendint type_)
    (setv key (str stringbuffer))
    (setv bufferedImageInfo (BufferedImageInfoFactory.hashMap.get key))
    (when (is bufferedImageInfo None)
      (setv bufferedImageInfo (BufferedImageInfo width height type_))
      (BufferedImageInfoFactory.hashMap.put key bufferedImageInfo))
    (return bufferedImageInfo)))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _BufferedImageInfoFactory_hashMap []
  (import java.util.HashMap [HashMap])
  (import org.allbinary.logic.StdUtil [StdUtil])
  (return (. (StdUtil.getInstance) (createHashMap))))

(lazy_static BufferedImageInfoFactory "hashMap" _BufferedImageInfoFactory_hashMap)

