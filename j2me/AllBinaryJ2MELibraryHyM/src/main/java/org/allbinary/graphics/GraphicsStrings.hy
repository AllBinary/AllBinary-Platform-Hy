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
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GraphicsStrings []
  (setv #^ GraphicsStrings instance None)
  (defn _init_fields [self]
    (setv self.ANIMATION "animation")
    (setv self.ANGLE "angle")
    (setv self.MOVEMENT_ANGLE "movement_angle")
    (setv self.ROTATION "rotation")
    (setv self.OPACITY "opacity")
    (setv self.HTML "HTML")
    (setv self.WIDTH "width")
    (setv self.HEIGHT "height")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GraphicsStrings.instance)))

(defn _GraphicsStrings_instance []
  (return (GraphicsStrings)))

(lazy_static GraphicsStrings "instance" _GraphicsStrings_instance)

