; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
; package org.allbinary.logic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass VectorUtil []
  (setv #^ VectorUtil instance None)
  (defn [staticmethod] getInstance []
    (return VectorUtil.instance))
  (defn getSize [self #^ object anyType]
    (import java.util.Vector [Vector])
    (setv vector anyType)
    (return (vector.size)))
  (defn elementAt [self #^ object anyType #^ int index]
    (import java.util.Vector [Vector])
    (setv vector anyType)
    (return (vector.elementAt index))))

; from java.util.Vector import Vector
; from jsinterop.annotations.JsType import JsType
(defn _VectorUtil_instance []
  (return (VectorUtil)))

(lazy_static VectorUtil "instance" _VectorUtil_instance)

