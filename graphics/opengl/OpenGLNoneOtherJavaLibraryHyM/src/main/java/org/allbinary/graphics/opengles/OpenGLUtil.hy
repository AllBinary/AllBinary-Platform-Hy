; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLUtil []
  (setv #^ OpenGLUtil instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLUtil.instance))
  (defn addImage [self image]
    (import javax.microedition.lcdui.Image [Image])
    (return image))
  (defn clear [self]
    None)
  (defn addRunnable [self runnable]
    None))

; from javax.microedition.lcdui.Image import Image
(defn _OpenGLUtil_instance []
  (return (OpenGLUtil)))

(lazy_static OpenGLUtil "instance" _OpenGLUtil_instance)

