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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OpenGLESImageTranslate []
  (setv #^ OpenGLESImageTranslate instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLESImageTranslate.instance))
  (defn translate [self #^ GL10 gl #^ OpenGLESImage openGLESImage #^ float x #^ float y]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (openGLESImage.imageProcessor.translate gl x y)
    None)
  (defn translate2 [self #^ GL10 gl #^ OpenGLESImage openGLESImage]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _OpenGLESImageTranslate_instance []
  (return (OpenGLESImageTranslate)))

(lazy_static OpenGLESImageTranslate "instance" _OpenGLESImageTranslate_instance)

