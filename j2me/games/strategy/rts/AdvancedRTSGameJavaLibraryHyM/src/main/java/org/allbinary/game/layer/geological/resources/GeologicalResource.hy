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
; package org.allbinary.game.layer.geological.resources
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass GeologicalResource []
  (defn _init_fields [self]
    (when (not-in "total" (vars self))
      (setv self.total 0))
    (when (not-in "initTotal" (vars self))
      (setv self.initTotal 0))
    None)
  (defn __init__ [self #^ int initTotal]
    (__class__._init_fields self)
    (setv self.initTotal initTotal)
    (self.init)
    None)
  (defn init [self]
    (self.setTotal self.initTotal)
    None)
  (defn add [self #^ int value]
    (setv max 2147483647)
    (if (> (if (and (<= (setx _jw (+ (self.getTotal) value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) max)
      (self.setTotal max)
      (self.setTotal (if (and (<= (setx _jw (+ (self.getTotal) value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn remove [self #^ int value]
    (if (< (if (and (<= (setx _jw (- (self.getTotal) value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
      (self.setTotal 0)
      (self.setTotal (if (and (<= (setx _jw (- (self.getTotal) value)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn getTotal [self]
    (return self.total))
  (defn setTotal [self #^ int total]
    (setv self.total total)
    None))


