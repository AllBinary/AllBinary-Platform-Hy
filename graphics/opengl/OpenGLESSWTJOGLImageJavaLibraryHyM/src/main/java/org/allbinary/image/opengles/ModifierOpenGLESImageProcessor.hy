; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.image.opengles.OpenGLESImageProcessor [OpenGLESImageProcessor])
(defclass [java_inherited_overloads] ModifierOpenGLESImageProcessor [OpenGLESImageProcessor]
  (setv #^ ModifierOpenGLESImageProcessor instanceC None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return ModifierOpenGLESImageProcessor.instanceC))
  (defn colorMask [self gl red green blue alpha]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (gl.glColor4f red green blue alpha)
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _ModifierOpenGLESImageProcessor_instanceC []
  (return (ModifierOpenGLESImageProcessor)))

(lazy_static ModifierOpenGLESImageProcessor "instanceC" _ModifierOpenGLESImageProcessor_instanceC)

