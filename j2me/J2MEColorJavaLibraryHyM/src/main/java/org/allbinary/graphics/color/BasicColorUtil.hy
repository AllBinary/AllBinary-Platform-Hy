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
; package org.allbinary.graphics.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicColorUtil []
  (setv #^ BasicColorUtil instance None)
  (defn _init_fields [self]
    (setv self.ZERO_ARRAY (* [None] 0))
    (setv self.ALPHA (- 0xff000000 0x100000000))
    (setv self.isAlpha True)
    (setv self.ffOpaque True)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BasicColorUtil.instance))
  (defn getRGB [self #^ int red #^ int green #^ int blue]
    (setv value 0)
    (when self.isAlpha
      (when self.ffOpaque
        (setv value self.ALPHA)))
    (setv value (| (- (% (+ (<< red (& 16 31)) 0x80000000) 0x100000000) 0x80000000) value))
    (setv value (| (- (% (+ (<< green (& 8 31)) 0x80000000) 0x100000000) 0x80000000) value))
    (setv value (| blue value))
    (return value))
  (defn getARGB [self #^ int alphaValue #^ int r #^ int g #^ int b]
    (return (if (and (<= (setx _jw (+ (& (- (% (+ (<< alphaValue (& 24 31)) 0x80000000) 0x100000000) 0x80000000) self.ALPHA) (& (- (% (+ (<< r (& 16 31)) 0x80000000) 0x100000000) 0x80000000) 0x00ff0000) (& (- (% (+ (<< g (& 8 31)) 0x80000000) 0x100000000) 0x80000000) 0x0000ff00) (& b 0x000000ff))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn get [self #^ int alphaValue #^ int color]
    (return (if (and (<= (setx _jw (+ (& (- (% (+ (<< alphaValue (& 24 31)) 0x80000000) 0x100000000) 0x80000000) self.ALPHA) color)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn invert [self #^ int color]
    (return (| (if (and (<= (setx _jw (- 0xffffff color)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.ALPHA))))

(defn _BasicColorUtil_instance []
  (return (BasicColorUtil)))

(lazy_static BasicColorUtil "instance" _BasicColorUtil_instance)

