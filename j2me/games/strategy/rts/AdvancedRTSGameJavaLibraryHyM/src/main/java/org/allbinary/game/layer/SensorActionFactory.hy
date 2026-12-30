; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SensorActionFactory []
  (setv #^ SensorActionFactory instance None)
  (defn _init_fields [self]
    (setv self.ATTACK (SensorAction "Attack"))
    (setv self.EVADE (SensorAction "Evade"))
    None)
  (defn [staticmethod] getInstance []
    (return SensorActionFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(import org.allbinary.game.layer.SensorAction [SensorAction])
(defn _SensorActionFactory_instance []
  (return (SensorActionFactory)))

(lazy_static SensorActionFactory "instance" _SensorActionFactory_instance)

