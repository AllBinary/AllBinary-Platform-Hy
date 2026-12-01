; Generated Code Do Not Modify
; package org.allbinary.device
(import __future__ [annotations])
(defclass OpenGLESGraphicsFactory []
  (defn getOpenGLESGraphicsInstance [self]
    (import org.allbinary.device.OpenGLESNullGraphicsFactory [OpenGLESNullGraphicsFactory])
    (return (OpenGLESNullGraphicsFactory.getInstance))))


