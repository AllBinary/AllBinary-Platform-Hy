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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.opengles.shader.ShaderUpdater [ShaderUpdater])
(defclass [java_inherited_overloads] CompositeShaderUpdater [ShaderUpdater]
  (setv #^ CompositeShaderUpdater instanceC None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commonSeps" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.commonSeps (CommonSeps.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return CompositeShaderUpdater.instanceC))
  (defn __init__ [self uniformBlockArray uniformArray attributeArray attributeHandleArray]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn onSurfaceCreated [self gl eglConfig programHandle]
    (import javax.microedition.khronos.egl.EGLConfig [EGLConfig])
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None)
  (defn onSurfaceDestroyed [self gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None))

; from javax.microedition.khronos.egl.EGLConfig import EGLConfig
; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _CompositeShaderUpdater_instanceC []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (CompositeShaderUpdater (. (StringUtil.getInstance) (getArrayInstance)) (. (StringUtil.getInstance) (getArrayInstance)) (. (StringUtil.getInstance) (getArrayInstance)) (. (NullUtil.getInstance) NULL_INT_ARRAY))))

(lazy_static CompositeShaderUpdater "instanceC" _CompositeShaderUpdater_instanceC)

