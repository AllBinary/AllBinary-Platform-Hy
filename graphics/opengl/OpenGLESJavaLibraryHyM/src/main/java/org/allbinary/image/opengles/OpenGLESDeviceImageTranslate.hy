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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.image.opengles.OpenGLESImageTranslate [OpenGLESImageTranslate])
(defclass [java_inherited_overloads] OpenGLESDeviceImageTranslate [OpenGLESImageTranslate]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "translateX" 0.0))
    (. (vars self) (setdefault "translateY" 0.0))
    (. (vars self) (setdefault "translateX2" 0.0))
    (. (vars self) (setdefault "translateY2" 0.0))
    None)
  (defn _init_fields [self]
    (setv self.translateX 0.0)
    (setv self.translateY 0.0)
    (setv self.translateX2 0.0)
    (setv self.translateY2 0.0)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn translate [self #^ GL10 gl #^ OpenGLESImage openGLESImage #^ float x #^ float y]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (openGLESImage.imageProcessor.translate gl (+ self.translateX (* openGLESImage.openGLESImageProperties.scaleX x)) (+ self.translateY (* openGLESImage.openGLESImageProperties.scaleY y)))
    None)
  (defn translate2 [self #^ GL10 gl #^ OpenGLESImage openGLESImage]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (openGLESImage.imageProcessor.translate gl self.translateX2 self.translateY2)
    None))

; from javax.microedition.khronos.opengles.GL10 import GL10

