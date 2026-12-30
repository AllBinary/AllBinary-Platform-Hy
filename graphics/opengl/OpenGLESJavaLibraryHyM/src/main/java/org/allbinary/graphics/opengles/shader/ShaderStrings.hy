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
(defclass ShaderStrings []
  (setv #^ ShaderStrings instance None)
  (defn _init_fields [self]
    (setv self.NO_PROGRAM_HANDLE "No program handle")
    (setv self.UNIFORM_BLOCK_HANDLE "Uniform Block Handle: ")
    (setv self.UNIFORM_HANDLE "Uniform Handle: ")
    (setv self.UNIFORM_ATTRIBUTE_HANDLE "Uniform Attribute Handle: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ShaderStrings.instance)))

(defn _ShaderStrings_instance []
  (return (ShaderStrings)))

(lazy_static ShaderStrings "instance" _ShaderStrings_instance)

