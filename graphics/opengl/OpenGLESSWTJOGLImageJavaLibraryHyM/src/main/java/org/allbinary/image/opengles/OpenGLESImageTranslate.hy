; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLESImageTranslate []
  (setv #^ OpenGLESImageTranslate instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLESImageTranslate.instance))
  (defn translate [self gl openGLESImage x y]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (openGLESImage.imageProcessor.translate gl x y)
    None)
  (defn translate2 [self gl openGLESImage]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _OpenGLESImageTranslate_instance []
  (return (OpenGLESImageTranslate)))

(lazy_static OpenGLESImageTranslate "instance" _OpenGLESImageTranslate_instance)

