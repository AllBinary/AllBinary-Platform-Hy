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
; package org.allbinary.image.opengles
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLESImageDraw []
  (setv #^ OpenGLESImageDraw instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLESImageDraw.instance))
  (defn drawRegion [self gl viewHeight x_src y_src width height x y z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None)
  (defn draw [self gl x y z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _OpenGLESImageDraw_instance []
  (return (OpenGLESImageDraw)))

(lazy_static OpenGLESImageDraw "instance" _OpenGLESImageDraw_instance)

