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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NullOpenGLTextureProcessor []
  (setv #^ OpenGLObject3dProcessor instance None)
  (defn [staticmethod] getInstance []
    (return NullOpenGLTextureProcessor.instance)))

(defn _NullOpenGLTextureProcessor_instance []
  (import org.allbinary.graphics.opengles.shader.OpenGLObject3dProcessor [OpenGLObject3dProcessor])
  (return (OpenGLObject3dProcessor)))

(lazy_static NullOpenGLTextureProcessor "instance" _NullOpenGLTextureProcessor_instance)

