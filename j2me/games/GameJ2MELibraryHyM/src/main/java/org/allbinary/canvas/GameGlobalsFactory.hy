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
; package org.allbinary.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameGlobalsFactory []
  (setv #^ GameGlobalsFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (setv self.newCanvas True)
    (setv self.newDisplaybleTime (- 2147483648))
    (setv self.point (. (PointFactory.getInstance) ZERO_ZERO))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameGlobalsFactory.instance)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
(defn _GameGlobalsFactory_instance []
  (return (GameGlobalsFactory)))

(lazy_static GameGlobalsFactory "instance" _GameGlobalsFactory_instance)

