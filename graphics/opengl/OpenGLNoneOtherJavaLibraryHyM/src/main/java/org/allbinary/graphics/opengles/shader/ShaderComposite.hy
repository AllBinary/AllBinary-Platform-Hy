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
(defclass ShaderComposite []
  (defn _init_fields [self]
    (import org.allbinary.graphics.opengles.NullOpenGLProcessorFactory [NullOpenGLProcessorFactory])
    (when (not-in "disableProgramShaderOpenGLProcessor" (vars self))
      (setv self.disableProgramShaderOpenGLProcessor None))
    (when (not-in "requiresOpenGLVersion" (vars self))
      (setv self.requiresOpenGLVersion None))
    (when (not-in "shaderArray" (vars self))
      (setv self.shaderArray None))
    (when (not-in "shaderInitializer" (vars self))
      (setv self.shaderInitializer None))
    (when (not-in "compositeShaderUpdater" (vars self))
      (setv self.compositeShaderUpdater None))
    (when (not-in "modelViewProjection" (vars self))
      (setv self.modelViewProjection None))
    (when (not-in "colorOpenGLProcessor" (vars self))
      (setv self.colorOpenGLProcessor None))
    (when (not-in "vertexOpenGLProcessor" (vars self))
      (setv self.vertexOpenGLProcessor None))
    (setv self.useProgramShaderOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.shaderMatrixOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.colorEnableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.normalEnableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.vertexEnableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.textureEnableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.colorDisableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.normalDisableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.vertexDisableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.textureDisableVertexAttribArrayOpenGLProcessor (NullOpenGLProcessorFactory.getInstance))
    (setv self.uniformLightPositionOpenGLProcessor (NullOpenGLTextureProcessor.getInstance))
    (setv self.uniformLightColorOpenGLProcessor (NullOpenGLTextureProcessor.getInstance))
    (setv self.uniformCameraPositionOpenGLProcessor (NullOpenGLTextureProcessor.getInstance))
    (setv self.uniformTextureUnitOpenGLProcessor (NullOpenGLTextureProcessor.getInstance))
    (when (not-in "programHandle" (vars self))
      (setv self.programHandle 0))
    None)
  (defn __init__ [self #^ str requiresOpenGLVersion #^ (get list Shader) shaderArray #^ CompositeShaderUpdater compositeShaderUpdater #^ ShaderInitializer shaderInitializer #^ ModelViewProjection modelViewProjection #^ OpenGLProcessor colorOpenGLProcessor #^ OpenGLProcessor vertexOpenGLProcessor #^ OpenGLProcessor disableProgramShaderOpenGLProcessor]
    (import org.allbinary.graphics.opengles.OpenGLProcessor [OpenGLProcessor])
    (__class__._init_fields self)
    (setv self.requiresOpenGLVersion requiresOpenGLVersion)
    (setv self.shaderArray shaderArray)
    (setv self.shaderInitializer shaderInitializer)
    (setv self.compositeShaderUpdater compositeShaderUpdater)
    (setv self.modelViewProjection modelViewProjection)
    (setv self.colorOpenGLProcessor colorOpenGLProcessor)
    (setv self.vertexOpenGLProcessor vertexOpenGLProcessor)
    (setv self.disableProgramShaderOpenGLProcessor disableProgramShaderOpenGLProcessor)
    None)
  (defn init [self #^ GL10 gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.programHandle (self.shaderInitializer.init gl self.shaderArray (. (StringUtil.getInstance) (getArrayInstance))))
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.graphics.opengles.NullOpenGLProcessorFactory import NullOpenGLProcessorFactory
; from org.allbinary.graphics.opengles.OpenGLProcessor import OpenGLProcessor
; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.graphics.opengles.shader.NullOpenGLTextureProcessor [NullOpenGLTextureProcessor])

