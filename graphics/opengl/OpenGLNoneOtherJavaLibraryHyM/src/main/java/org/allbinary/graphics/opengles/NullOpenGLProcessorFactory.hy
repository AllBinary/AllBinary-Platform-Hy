; Generated Code Do Not Modify
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NullOpenGLProcessorFactory []
  (setv #^ OpenGLProcessor instance None)
  (defn [staticmethod] getInstance []
    (return NullOpenGLProcessorFactory.instance)))

(defn _NullOpenGLProcessorFactory_instance []
  (import org.allbinary.graphics.opengles.OpenGLProcessor [OpenGLProcessor])
  (return (OpenGLProcessor)))

(lazy_static NullOpenGLProcessorFactory "instance" _NullOpenGLProcessorFactory_instance)

