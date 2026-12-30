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
(import org.allbinary.graphics.opengles.shader.ShaderUpdater [ShaderUpdater])
(defclass [java_inherited_overloads] AppRendererShaderUpdaterFactory [ShaderUpdater]
  (setv #^ AppRendererShaderUpdaterFactory instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "NULL_SHADER_COMPOSITE_ARRAY" None))
    (. (vars self) (setdefault "shaderCompositeArray" None))
    (. (vars self) (setdefault "shaderOpenGLProcessorArray" None))
    None)
  (defn _init_fields [self]
    (setv self.NULL_SHADER_COMPOSITE_ARRAY (* [None] 0))
    (setv self.shaderCompositeArray self.NULL_SHADER_COMPOSITE_ARRAY)
    (setv self.shaderOpenGLProcessorArray (* [None] 0))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AppRendererShaderUpdaterFactory.instanceC))
  (defn getTestShaders [self]
    (return self.shaderOpenGLProcessorArray))
  (defn setShaderComposite [self #^ object object3d]
    None))

(defn _AppRendererShaderUpdaterFactory_instanceC []
  (return (AppRendererShaderUpdaterFactory)))

(lazy_static AppRendererShaderUpdaterFactory "instanceC" _AppRendererShaderUpdaterFactory_instanceC)

