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
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLImageSpecificFactory []
  (setv #^ OpenGLImageSpecificFactory instance None)
  (defn _init_fields [self]
    (setv self.imageFactory OpenGLImageFactory.NULL_OPENGL_IMAGE_FACTORY)
    (setv self.updating False)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLImageSpecificFactory.instance))
  (defn setImageFactory [self #^ OpenGLImageFactory imageFactory]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.imageFactory imageFactory)
    (PreLogUtil.put (str (. (StringMaker) (append "Selected Image Factory: ") (append (. (StringUtil.getInstance) (toString self.imageFactory))))) self "setImageFactory")
    None)
  (defn getImageFactory [self]
    (return self.imageFactory)))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.image.opengles.OpenGLImageFactory [OpenGLImageFactory])
(defn _OpenGLImageSpecificFactory_instance []
  (return (OpenGLImageSpecificFactory)))

(lazy_static OpenGLImageSpecificFactory "instance" _OpenGLImageSpecificFactory_instance)

