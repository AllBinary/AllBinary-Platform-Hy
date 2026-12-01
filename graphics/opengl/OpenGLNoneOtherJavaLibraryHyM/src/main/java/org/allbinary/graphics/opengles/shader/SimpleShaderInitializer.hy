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
(import org.allbinary.graphics.opengles.shader.ShaderInitializer [ShaderInitializer])
(defclass [java_inherited_overloads] SimpleShaderInitializer [ShaderInitializer]
  (setv #^ SimpleShaderInitializer instanceC None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return SimpleShaderInitializer.instanceC)))

(defn _SimpleShaderInitializer_instanceC []
  (return (SimpleShaderInitializer)))

(lazy_static SimpleShaderInitializer "instanceC" _SimpleShaderInitializer_instanceC)

