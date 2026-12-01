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
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLVersionValidator []
  (setv #^ OpenGLVersionValidator instance None)
  (defn _init_fields [self]
    (setv self.EGL_CONTEXT_CLIENT_VERSION_VALUE (- 1))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLVersionValidator.instance))
  (defn isGL31OrHigher [self]
    (return False))
  (defn isAvailable [self glVersionRequired]
    (return False))
  (defn setShaderComposite [self shaderComposite anyType]
    (import org.allbinary.graphics.opengles.shader.ShaderComposite [ShaderComposite])
    None))

; from org.allbinary.graphics.opengles.shader.ShaderComposite import ShaderComposite
(defn _OpenGLVersionValidator_instance []
  (return (OpenGLVersionValidator)))

(lazy_static OpenGLVersionValidator "instance" _OpenGLVersionValidator_instance)

