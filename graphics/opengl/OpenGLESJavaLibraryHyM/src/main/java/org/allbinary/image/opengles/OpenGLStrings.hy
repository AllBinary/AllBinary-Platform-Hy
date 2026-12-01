; Generated Code Do Not Modify
; package org.allbinary.image.opengles
(import __future__ [annotations])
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

