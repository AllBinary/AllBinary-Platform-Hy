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
(defclass OpenGLESImageProcessor []
  (setv #^ OpenGLESImageProcessor instance None)
  (defn [staticmethod] getInstance []
    (return OpenGLESImageProcessor.instance))
  (defn translate [self #^ GL10 gl #^ float translateX #^ float translateY]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (gl.glTranslatef translateX translateY 0)
    None)
  (defn rotate [self #^ GL10 gl #^ float angle]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (gl.glRotatef (- angle) 0 0 1)
    None)
  (defn scale [self #^ GL10 gl #^ float scaleX #^ float scaleY]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (gl.glScalef scaleX scaleY 1)
    None)
  (defn colorMask [self #^ GL10 gl #^ float red #^ float green #^ float blue #^ float alpha]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10
(defn _OpenGLESImageProcessor_instance []
  (return (OpenGLESImageProcessor)))

(lazy_static OpenGLESImageProcessor "instance" _OpenGLESImageProcessor_instance)

