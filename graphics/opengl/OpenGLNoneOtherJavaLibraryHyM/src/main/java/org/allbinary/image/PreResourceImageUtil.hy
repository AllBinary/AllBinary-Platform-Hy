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
; package org.allbinary.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PreResourceImageUtil []
  (setv #^ PreResourceImageUtil instance None)
  (defn [staticmethod] getInstance []
    (return PreResourceImageUtil.instance))
  (defn encapsulate [self #^ Image image]
    (import javax.microedition.lcdui.Image [Image])
    (return image))
  (defn updateGL [self #^ GL gl #^ Image image]
    (import javax.microedition.khronos.opengles.GL [GL])
    (import javax.microedition.lcdui.Image [Image])
    None)
  (defn update [self #^ Graphics graphics #^ Image image]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import javax.microedition.lcdui.Image [Image])
    None))

; from javax.microedition.khronos.opengles.GL import GL
; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Image import Image
(defn _PreResourceImageUtil_instance []
  (return (PreResourceImageUtil)))

(lazy_static PreResourceImageUtil "instance" _PreResourceImageUtil_instance)

