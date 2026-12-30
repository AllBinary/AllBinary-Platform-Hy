; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.graphics.opengles.shader
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ShaderUpdater []
  (setv #^ ShaderUpdater instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.opengles.renderer.RendererStrings [RendererStrings])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.rendererStrings (RendererStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ShaderUpdater.instance))
  (defn onSurfaceCreated [self #^ GL10 gl #^ EGLConfig eglConfig]
    (import javax.microedition.khronos.egl.EGLConfig [EGLConfig])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None))

; from javax.microedition.khronos.egl.EGLConfig import EGLConfig
; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.graphics.opengles.renderer.RendererStrings import RendererStrings
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ShaderUpdater_instance []
  (return (ShaderUpdater)))

(lazy_static ShaderUpdater "instance" _ShaderUpdater_instance)

