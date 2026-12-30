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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.opengles.shader.ShaderComposite [ShaderComposite])
(defclass [java_inherited_overloads] NullShaderComposite [ShaderComposite]
  (setv #^ NullShaderComposite instance None)
  (defn [staticmethod] getInstance []
    (return NullShaderComposite.instance))
  (defn __init__ [self #^ str requiresOpenGLVersion #^ (get list Shader) shaderArray #^ CompositeShaderUpdater compositeShaderUpdater #^ ShaderInitializer shaderInitializer #^ ModelViewProjection modelViewProjection #^ OpenGLProcessor colorOpenGLProcessor #^ OpenGLProcessor vertexOpenGLProcessor #^ OpenGLProcessor disableProgramShaderOpenGLProcessor]
    (import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory [NullOpenGLProcessorFactory])
    (import org.allbinary.graphics.opengles.OpenGLProcessor [OpenGLProcessor])
    (. (super) (__init__ requiresOpenGLVersion shaderArray compositeShaderUpdater shaderInitializer modelViewProjection colorOpenGLProcessor vertexOpenGLProcessor disableProgramShaderOpenGLProcessor))
    (setv self.useProgramShaderOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.graphics.opengles.NullOpenGLProcessorFactory import NullOpenGLProcessorFactory
; from org.allbinary.graphics.opengles.OpenGLCapabilities import OpenGLCapabilities
; from org.allbinary.graphics.opengles.OpenGLProcessor import OpenGLProcessor
(defn _NullShaderComposite_instance []
  (import org.allbinary.graphics.opengles.shader.Shader [Shader])
  (import org.allbinary.graphics.opengles.shader.Shader [Shader])
  (import org.allbinary.graphics.opengles.shader.CompositeShaderUpdater [CompositeShaderUpdater])
  (import org.allbinary.graphics.opengles.shader.ShaderInitializer [ShaderInitializer])
  (import org.allbinary.graphics.opengles.shader.ModelViewProjection [ModelViewProjection])
  (import javax.microedition.khronos.opengles.GL10 [GL10])
  (import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory [NullOpenGLProcessorFactory])
  (import org.allbinary.graphics.opengles.OpenGLCapabilities [OpenGLCapabilities])
  (defclass _JavaListenerN65746 [NullShaderComposite]
    (defn init [self #^ GL10 gl]
      (import javax.microedition.khronos.opengles.GL10 [GL10])
      None))
  (return (_JavaListenerN65746 (. (OpenGLCapabilities.getInstance) VERSION_2_0) [(Shader) (Shader)] (CompositeShaderUpdater.getInstance) (ShaderInitializer.getInstance) (ModelViewProjection.getInstance) (NullOpenGLProcessorFactory.getInstance) (NullOpenGLProcessorFactory.getInstance) (NullOpenGLProcessorFactory.getInstance))))

(lazy_static NullShaderComposite "instance" _NullShaderComposite_instance)
; Cython: the anonymous class of a static field initializer
(defn _JavaListenerN65746 [#* args]
  (import org.allbinary.graphics.opengles.shader.Shader [Shader])
  (import org.allbinary.graphics.opengles.shader.Shader [Shader])
  (import org.allbinary.graphics.opengles.shader.CompositeShaderUpdater [CompositeShaderUpdater])
  (import org.allbinary.graphics.opengles.shader.ShaderInitializer [ShaderInitializer])
  (import org.allbinary.graphics.opengles.shader.ModelViewProjection [ModelViewProjection])
  (import javax.microedition.khronos.opengles.GL10 [GL10])
  (import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory [NullOpenGLProcessorFactory])
  (import org.allbinary.graphics.opengles.OpenGLCapabilities [OpenGLCapabilities])
  (defclass _JavaListenerN65746 [NullShaderComposite]
    (defn init [self #^ GL10 gl]
      (import javax.microedition.khronos.opengles.GL10 [GL10])
      None))
  (return (_JavaListenerN65746 #* args)))


