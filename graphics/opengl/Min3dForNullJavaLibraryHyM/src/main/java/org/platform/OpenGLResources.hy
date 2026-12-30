; Generated Code Do Not Modify
; package org.platform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLResources []
  (setv #^ OpenGLResources instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLResources.instance))
  (defn init [self]
    None)
  (defn isExcluded [self #^ str name]
    (raise (RuntimeError)))
  (defn getIdentifier [self #^ str name #^ str defType #^ str defPackage]
    (raise (RuntimeError)))
  (defn openRawResource [self #^ int id]
    (import java.io.InputStream [InputStream])
    (raise (RuntimeError)))
  (defn openRawResourceFromName [self #^ str resourceName]
    (import java.io.InputStream [InputStream])
    (raise (RuntimeError)))
  (defn getResourceAsStream [self #^ str resourceName]
    (import java.io.InputStream [InputStream])
    (raise (RuntimeError)))
  (defn getPackageName [self]
    (raise (RuntimeError))))

; from java.io.InputStream import InputStream
(defn _OpenGLResources_instance []
  (return (OpenGLResources)))

(lazy_static OpenGLResources "instance" _OpenGLResources_instance)

