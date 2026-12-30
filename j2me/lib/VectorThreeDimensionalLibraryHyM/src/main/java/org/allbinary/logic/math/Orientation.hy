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
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass Orientation []
  (setv #^ Orientation NONE None)
  (setv #^ Orientation SINGLETON None)
  (defn _init_fields [self]
    (setv self.yaw (BasicDecimal 0))
    (setv self.pitch (BasicDecimal 0))
    (setv self.roll (BasicDecimal 0))
    None)
  (defn [staticmethod] getInstance [#^ int yaw #^ int pitch #^ int roll]
    (Orientation.SINGLETON.yaw.setint yaw)
    (Orientation.SINGLETON.pitch.setint pitch)
    (Orientation.SINGLETON.roll.setint roll)
    (return Orientation.SINGLETON))
  (defn __init__ [self #^ int yaw #^ int pitch #^ int roll]
    (__class__._init_fields self)
    (self.yaw.setint yaw)
    (self.pitch.setint pitch)
    (self.roll.setint roll)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "Y: ")
    (stringBuffer.append (str self.yaw))
    (stringBuffer.append " P: ")
    (stringBuffer.append (str self.pitch))
    (stringBuffer.append " R: ")
    (stringBuffer.append (str self.roll))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
(import org.allbinary.logic.math.BasicDecimal [BasicDecimal])
(defn _Orientation_NONE []
  (return (Orientation 0 0 0)))

(lazy_static Orientation "NONE" _Orientation_NONE)
(defn _Orientation_SINGLETON []
  (return (Orientation 0 0 0)))

(lazy_static Orientation "SINGLETON" _Orientation_SINGLETON)

