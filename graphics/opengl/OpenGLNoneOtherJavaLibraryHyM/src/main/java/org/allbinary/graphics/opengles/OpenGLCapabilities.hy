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
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLCapabilities []
  (setv #^ OpenGLCapabilities instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.CUSTOM_GL_SURFACE_VIEW True)
    (setv self.VERSION_1_0 "1.0")
    (setv self.VERSION_1_1 "1.1")
    (setv self.VERSION_2_0 "2.0")
    (setv self.VERSION_3_0 "3.0")
    (setv self.VERSION_3_1 "3.1")
    (setv self.VERSION_3_2 "3.2")
    (setv self.VERSION_HIGHER_THAN_EXISTS "999.999")
    (setv self.glVersion (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.shaderVersion 0)
    (setv self.glInstanceVersion (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.maxTextureSize 64)
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLCapabilities.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn isInitialized [self]
    (return True))
  (defn initCapabilities [self #^ object gl]
    None)
  (defn isGlExtensionDrawTexture [self]
    (return False))
  (defn getGlVersion [self]
    (return self.glVersion))
  (defn isVertexBufferObjectSupport [self]
    (return False))
  (defn isTextureSizeValid [self #^ int widthAndHeight]
    (return True)))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _OpenGLCapabilities_instance []
  (return (OpenGLCapabilities)))

(lazy_static OpenGLCapabilities "instance" _OpenGLCapabilities_instance)

