; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLUtil []
  (setv #^ OpenGLUtil instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLUtil.instance))
  (defn addImage [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (return image))
  (defn clear [self]
    None)
  (defn addRunnable [self #^ object runnable]
    None))

; from javax.microedition.lcdui.Image import Image
(defn _OpenGLUtil_instance []
  (return (OpenGLUtil)))

(lazy_static OpenGLUtil "instance" _OpenGLUtil_instance)

