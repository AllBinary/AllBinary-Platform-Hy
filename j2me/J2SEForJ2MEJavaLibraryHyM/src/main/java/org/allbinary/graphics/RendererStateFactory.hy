; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
;  
; By agreeing to this license you and any business entity you represent are 
; legally bound to the AllBinary Open License Version 1 legal agreement. 
;  
; You may obtain the AllBinary Open License Version 1 legal agreement from 
; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;  
; Created By: Travis Berthelot 
;   
; Generated Code Do Not Modify
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RendererStateFactory []
  (setv #^ RendererStateFactory instance None)
  (defn _init_fields [self]
    (setv self.loaded False)
    (setv self.surfaceChanged False)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return RendererStateFactory.instance))
  (defn setLoaded [self #^ bool loaded]
    (setv self.loaded loaded)
    None)
  (defn isLoaded [self]
    (return self.loaded))
  (defn setSurfaceChanged [self #^ bool initialized]
    (setv self.surfaceChanged initialized)
    None)
  (defn isSurfaceChanged [self]
    (return self.surfaceChanged)))

(defn _RendererStateFactory_instance []
  (return (RendererStateFactory)))

(lazy_static RendererStateFactory "instance" _RendererStateFactory_instance)

