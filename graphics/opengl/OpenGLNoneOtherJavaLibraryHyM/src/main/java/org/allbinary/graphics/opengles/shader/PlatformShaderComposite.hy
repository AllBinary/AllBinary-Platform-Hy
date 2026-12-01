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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.opengles.shader.ShaderComposite [ShaderComposite])
(defclass [java_inherited_overloads] PlatformShaderComposite [ShaderComposite]
  (defn __init__ [self requiresOpenGLVersion shaderArray compositeShaderUpdater shaderInitializer modelViewProjection colorOpenGLProcessor vertexOpenGLProcessor]
    (import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory [NullOpenGLProcessorFactory])
    (import org.allbinary.graphics.opengles.OpenGLProcessor [OpenGLProcessor])
    (. (super) (__init__ requiresOpenGLVersion shaderArray compositeShaderUpdater shaderInitializer modelViewProjection colorOpenGLProcessor vertexOpenGLProcessor (NullOpenGLProcessorFactory.getInstance)))
    None))

; from org.allbinary.graphics.opengles.NullOpenGLProcessorFactory import NullOpenGLProcessorFactory
; from org.allbinary.graphics.opengles.OpenGLProcessor import OpenGLProcessor

