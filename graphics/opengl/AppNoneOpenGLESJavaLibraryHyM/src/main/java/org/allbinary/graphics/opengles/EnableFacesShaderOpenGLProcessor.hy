; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.threed.min3d.renderer.processor.ObjectThreedOpenGLProcessor [ObjectThreedOpenGLProcessor])
(defclass [java_inherited_overloads] EnableFacesShaderOpenGLProcessor [ObjectThreedOpenGLProcessor]
  (setv #^ EnableFacesShaderOpenGLProcessor instance None)
  (defn [staticmethod] getInstance []
    (return EnableFacesShaderOpenGLProcessor.instance))
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn process [self #^ GL10 gl #^ object anyType]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _EnableFacesShaderOpenGLProcessor_instance []
  (return (EnableFacesShaderOpenGLProcessor)))

(lazy_static EnableFacesShaderOpenGLProcessor "instance" _EnableFacesShaderOpenGLProcessor_instance)

