; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLThreadUtil []
  (setv #^ OpenGLThreadUtil instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLThreadUtil.instance))
  (defn set [self #^ object glSurfaceView]
    None)
  (defn onPause [self]
    None)
  (defn onResume [self]
    None))

(defn _OpenGLThreadUtil_instance []
  (return (OpenGLThreadUtil)))

(lazy_static OpenGLThreadUtil "instance" _OpenGLThreadUtil_instance)

