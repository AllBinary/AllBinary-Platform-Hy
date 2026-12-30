; Generated Code Do Not Modify
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLStrings []
  (setv #^ OpenGLStrings instance None)
  (defn _init_fields [self]
    (setv self.GL_ERROR_LABEL "GLError: ")
    (setv self.SET "set(GL10)")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLStrings.instance)))

(defn _OpenGLStrings_instance []
  (return (OpenGLStrings)))

(lazy_static OpenGLStrings "instance" _OpenGLStrings_instance)

