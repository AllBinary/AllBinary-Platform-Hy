;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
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
; package org.allbinary.graphics.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLFeatureUtil []
  (setv #^ OpenGLFeatureUtil instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLFeatureUtil.instance))
  (defn __init__ [self]
    None)
  (defn isAnyThreed [self]
    (return False)))

(defn _OpenGLFeatureUtil_instance []
  (return (OpenGLFeatureUtil)))

(lazy_static OpenGLFeatureUtil "instance" _OpenGLFeatureUtil_instance)

