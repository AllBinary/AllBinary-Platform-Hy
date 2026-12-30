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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLESImageDraw []
  (setv #^ OpenGLESImageDraw instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLESImageDraw.instance))
  (defn drawRegion [self #^ GL10 gl #^ int viewHeight #^ float x_src #^ float y_src #^ float width #^ float height #^ int x #^ int y #^ int z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None)
  (defn draw [self #^ GL10 gl #^ int x #^ int y #^ int z]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _OpenGLESImageDraw_instance []
  (return (OpenGLESImageDraw)))

(lazy_static OpenGLESImageDraw "instance" _OpenGLESImageDraw_instance)

