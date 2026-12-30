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
; package org.allbinary.graphics.opengles.shader
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ShaderInitializer []
  (setv #^ ShaderInitializer instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ShaderInitializer.instance))
  (defn init [self #^ GL10 gl #^ (get list Shader) shader #^ (get list str) attributeArray]
    (import javax.microedition.khronos.opengles.GL10 [GL10])
    (return (- 1))))

; from javax.microedition.khronos.opengles.GL10 import GL10
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _ShaderInitializer_instance []
  (return (ShaderInitializer)))

(lazy_static ShaderInitializer "instance" _ShaderInitializer_instance)

