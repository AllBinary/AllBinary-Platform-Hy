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
(defclass [java_inherited_overloads] CompositeShaderUpdater [ShaderUpdater]
  (setv #^ CompositeShaderUpdater instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonSeps" None))
    (. (vars self) (setdefault "shaderStrings" None))
    (. (vars self) (setdefault "uniformBlockHandleArray" None))
    (. (vars self) (setdefault "uniformBlockArray" None))
    (. (vars self) (setdefault "uniformHandleArray" None))
    (. (vars self) (setdefault "uniformArray" None))
    (. (vars self) (setdefault "attributeHandleArray" None))
    (. (vars self) (setdefault "attributeArray" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.shaderStrings (ShaderStrings.getInstance))
    (when (not-in "uniformBlockHandleArray" (vars self))
      (setv self.uniformBlockHandleArray None))
    (when (not-in "uniformBlockArray" (vars self))
      (setv self.uniformBlockArray None))
    (when (not-in "uniformHandleArray" (vars self))
      (setv self.uniformHandleArray None))
    (when (not-in "uniformArray" (vars self))
      (setv self.uniformArray None))
    (when (not-in "attributeHandleArray" (vars self))
      (setv self.attributeHandleArray None))
    (when (not-in "attributeArray" (vars self))
      (setv self.attributeArray None))
    None)
  (defn [staticmethod] getInstance []
    (return CompositeShaderUpdater.instanceC))
  (defn __init__ [self #^ (get list str) uniformBlockArray #^ (get list str) uniformArray #^ (get list str) attributeArray #^ (get list int) attributeHandleArray]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.uniformBlockArray uniformBlockArray)
    (setv self.uniformBlockHandleArray (* [0] (len self.uniformBlockArray)))
    (setv self.uniformArray uniformArray)
    (setv self.uniformHandleArray (* [0] (len self.uniformArray)))
    (setv self.attributeArray attributeArray)
    (setv self.attributeHandleArray attributeHandleArray)
    None)
  (defn onSurfaceCreated [self #^ GL10 gl #^ EGLConfig eglConfig #^ int programHandle]
    (import javax.microedition.khronos.egl.EGLConfig [EGLConfig])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None)
  (defn onSurfaceDestroyed [self #^ GL10 gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None))

; from javax.microedition.khronos.egl.EGLConfig import EGLConfig
; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
(import org.allbinary.graphics.opengles.shader.ShaderStrings [ShaderStrings])
(defn _CompositeShaderUpdater_instanceC []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (CompositeShaderUpdater (. (StringUtil.getInstance) (getArrayInstance)) (. (StringUtil.getInstance) (getArrayInstance)) (. (StringUtil.getInstance) (getArrayInstance)) (. (NullUtil.getInstance) NULL_INT_ARRAY))))

(lazy_static CompositeShaderUpdater "instanceC" _CompositeShaderUpdater_instanceC)

