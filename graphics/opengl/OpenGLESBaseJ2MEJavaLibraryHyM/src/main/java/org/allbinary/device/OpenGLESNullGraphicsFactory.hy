; Generated Code Do Not Modify
; package org.allbinary.device
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLESNullGraphicsFactory []
  (setv #^ OpenGLESGraphics instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLESNullGraphicsFactory.instance)))

(defn _OpenGLESNullGraphicsFactory_instance []
  (import org.allbinary.device.OpenGLESGraphics [OpenGLESGraphics])
  (return (OpenGLESGraphics)))

(lazy_static OpenGLESNullGraphicsFactory "instance" _OpenGLESNullGraphicsFactory_instance)

