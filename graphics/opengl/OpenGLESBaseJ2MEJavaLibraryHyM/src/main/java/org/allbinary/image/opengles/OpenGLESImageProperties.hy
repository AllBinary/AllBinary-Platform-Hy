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
(defclass OpenGLESImageProperties []
  (defn _init_fields [self]
    (setv self.textureID (- 1))
    (setv self.scaleX 1.0)
    (setv self.scaleY 1.0)
    (setv self.scaleX2 1.0)
    (setv self.scaleY2 1.0)
    (when (not-in "angle" (vars self))
      (setv self.angle 0))
    (setv self.redf 1.0)
    (setv self.greenf 1.0)
    (setv self.bluef 1.0)
    (when (not-in "alphaf" (vars self))
      (setv self.alphaf 0.0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None))


