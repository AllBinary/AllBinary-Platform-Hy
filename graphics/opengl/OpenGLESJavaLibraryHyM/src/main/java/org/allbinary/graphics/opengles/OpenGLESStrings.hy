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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass OpenGLESStrings []
  (defn set [self #^ GL10 gl]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn initFont [self #^ GL10 gl #^ int width #^ int height]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn update [self #^ GL10 gl #^ int width #^ int height]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (raise (RuntimeError)))
  (defn drawChar [self #^ GL10 gl #^ Graphics graphics #^ str character #^ int x #^ int y #^ int anchor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (RuntimeError)))
  (defn drawChars [self #^ GL10 gl #^ Graphics graphics #^ (get list str) data #^ int offset #^ int length #^ int x #^ int y #^ int anchor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (RuntimeError)))
  (defn drawString [self #^ GL10 gl #^ Graphics graphics #^ str string #^ int x #^ int y #^ int anchor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (RuntimeError)))
  (defn drawSubstring [self #^ GL10 gl #^ Graphics graphics #^ str string #^ int offset #^ int len_ #^ int x #^ int y #^ int anchor]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (RuntimeError)))
  (defn charWidth [self #^ str ch]
    (raise (RuntimeError)))
  (defn charsWidth [self #^ (get list str) ch #^ int offset #^ int length]
    (raise (RuntimeError)))
  (defn stringWidth_j1 [self #^ str string]
    (raise (RuntimeError)))
  (defn stringWidth_j3 [self #^ str string #^ int offset #^ int len_]
    (raise (RuntimeError)))
  (defn stringWidth [self #* args]
    (setv implementation (__class__.__dict__.get (+ "stringWidth_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (stringWidth #* args)))))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics

