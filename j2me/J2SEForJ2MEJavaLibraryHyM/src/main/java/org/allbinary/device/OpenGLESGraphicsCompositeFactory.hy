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
; package org.allbinary.device
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLESGraphicsCompositeFactory []
  (setv #^ OpenGLESGraphicsCompositeFactory instance None)
  (defn _init_fields [self]
    (setv self.openGLESGraphicsFactory (OpenGLESGraphicsFactory))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return OpenGLESGraphicsCompositeFactory.instance))
  (defn set [self openGLESGraphicsFactory]
    (setv self.openGLESGraphicsFactory openGLESGraphicsFactory)
    None)
  (defn get [self]
    (return self.openGLESGraphicsFactory)))

(import org.allbinary.device.OpenGLESGraphicsFactory [OpenGLESGraphicsFactory])
(defn _OpenGLESGraphicsCompositeFactory_instance []
  (return (OpenGLESGraphicsCompositeFactory)))

(lazy_static OpenGLESGraphicsCompositeFactory "instance" _OpenGLESGraphicsCompositeFactory_instance)

