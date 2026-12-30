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
; package org.allbinary.animation.image
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass AnimationFactoryInitializationVisitor []
  (defn _init_fields [self]
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    (when (not-in "originalDx" (vars self))
      (setv self.originalDx 0))
    (when (not-in "originalDy" (vars self))
      (setv self.originalDy 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn visit [self]
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv commonLabels (CommonLabels.getInstance))
    (setv stringBuffer (StringMaker))
    (. (stringBuffer.append (. (PositionStrings.getInstance) DX_LABEL)) (appendfloat (float self.dx)))
    (. (stringBuffer.append (. (PositionStrings.getInstance) DY_LABEL)) (appendfloat (float self.dy)))
    (stringBuffer.append commonLabels.WIDTH_LABEL)
    (stringBuffer.appendint self.width)
    (stringBuffer.append commonSeps.SPACE)
    (stringBuffer.append commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint self.height)
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps

