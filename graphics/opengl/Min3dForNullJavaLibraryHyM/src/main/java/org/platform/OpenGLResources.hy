; Generated Code Do Not Modify
; package org.platform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLResources []
  (setv #^ OpenGLResources instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLResources.instance))
  (defn init [self]
    None)
  (defn isExcluded [self name]
    (raise (RuntimeError)))
  (defn getIdentifier [self name defType defPackage]
    (raise (RuntimeError)))
  (defn openRawResource [self id]
    (import java.io.InputStream [InputStream])
    (raise (RuntimeError)))
  (defn openRawResourceFromName [self resourceName]
    (import java.io.InputStream [InputStream])
    (raise (RuntimeError)))
  (defn getResourceAsStream [self resourceName]
    (import java.io.InputStream [InputStream])
    (raise (RuntimeError)))
  (defn getPackageName [self]
    (raise (RuntimeError))))

; from java.io.InputStream import InputStream
(defn _OpenGLResources_instance []
  (return (OpenGLResources)))

(lazy_static OpenGLResources "instance" _OpenGLResources_instance)

