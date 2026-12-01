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
; package org.allbinary.graphics.opengles.vbo
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.threed.min3d.renderer.processor.ObjectThreedOpenGLProcessor [ObjectThreedOpenGLProcessor])
(defclass [java_inherited_overloads] VertexAttributePointerVBOOpenGLProcessor [ObjectThreedOpenGLProcessor]
  (setv #^ VertexAttributePointerVBOOpenGLProcessor instance None)
  (defn [staticmethod] getInstance []
    (return VertexAttributePointerVBOOpenGLProcessor.instance))
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn process [self gl anyType]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError))))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _VertexAttributePointerVBOOpenGLProcessor_instance []
  (return (VertexAttributePointerVBOOpenGLProcessor)))

(lazy_static VertexAttributePointerVBOOpenGLProcessor "instance" _VertexAttributePointerVBOOpenGLProcessor_instance)

