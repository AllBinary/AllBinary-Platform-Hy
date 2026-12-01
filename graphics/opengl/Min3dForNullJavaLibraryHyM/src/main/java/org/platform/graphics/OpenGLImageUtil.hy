; Generated Code Do Not Modify
; package org.platform.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.image.opengles.OpenGLImageUtilBase [OpenGLImageUtilBase])
(defclass [java_inherited_overloads] OpenGLImageUtil [OpenGLImageUtilBase]
  (setv #^ OpenGLImageUtil instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLImageUtil.instance)))

(defn _OpenGLImageUtil_instance []
  (return (OpenGLImageUtil)))

(lazy_static OpenGLImageUtil "instance" _OpenGLImageUtil_instance)

