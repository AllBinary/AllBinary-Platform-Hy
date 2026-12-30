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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.threed.min3d.renderer.processor.ObjectThreedOpenGLProcessor [ObjectThreedOpenGLProcessor])
(defclass [java_inherited_overloads] TextureAttributePointerVBOOpenGLProcessor [ObjectThreedOpenGLProcessor]
  (setv #^ TextureAttributePointerVBOOpenGLProcessor instance None)
  (defn [staticmethod] getInstance []
    (return TextureAttributePointerVBOOpenGLProcessor.instance))
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn process [self #^ GL10 gl #^ object anyType]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError))))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _TextureAttributePointerVBOOpenGLProcessor_instance []
  (return (TextureAttributePointerVBOOpenGLProcessor)))

(lazy_static TextureAttributePointerVBOOpenGLProcessor "instance" _TextureAttributePointerVBOOpenGLProcessor_instance)

