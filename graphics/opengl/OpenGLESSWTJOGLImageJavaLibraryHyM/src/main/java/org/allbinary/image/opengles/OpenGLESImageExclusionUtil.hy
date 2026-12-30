; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLESImageExclusionUtil []
  (setv #^ OpenGLESImageExclusionUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.EXCLUSION "font")
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLESImageExclusionUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isCustomScaling [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (setv imageName (image.getName))
    (setv isNormalScaling (or (= (self.list_.size) 0) (imageName.startswith self.EXCLUSION)))
    (if isNormalScaling
      (return False)
      (do
        (setv size (self.list_.size))
        (setv name None)
        (for [index (range 0 size)]
          (setv name (self.list_.get index))
          (when (imageName.startswith name)
            (setv isNormalScaling True)))))
    (if isNormalScaling
      (return False)
      (return True))
    None))

; from javax.microedition.lcdui.Image import Image
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _OpenGLESImageExclusionUtil_instance []
  (return (OpenGLESImageExclusionUtil)))

(lazy_static OpenGLESImageExclusionUtil "instance" _OpenGLESImageExclusionUtil_instance)

