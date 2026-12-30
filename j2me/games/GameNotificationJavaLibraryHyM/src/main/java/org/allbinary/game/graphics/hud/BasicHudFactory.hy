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
; package org.allbinary.game.graphics.hud
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicHudFactory []
  (setv #^ BasicHudFactory instance None)
  (defn _init_fields [self]
    (setv self.DIRECTION_EXCEPTION "Only Horizontal Direction is Allowed Currently")
    (setv self.VERTICAL 0)
    (setv self.HORIZONTAL 1)
    (setv self.BOTTOMLEFT 0)
    (setv self.BOTTOMRIGHT 1)
    (setv self.TOPLEFT 2)
    (setv self.TOPRIGHT 3)
    (setv self.BOTTOMCENTER 4)
    (setv self.TOPCENTER 5)
    (setv self.ABSOLUTE 6)
    None)
  (defn [staticmethod] getInstance []
    (return BasicHudFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _BasicHudFactory_instance []
  (return (BasicHudFactory)))

(lazy_static BasicHudFactory "instance" _BasicHudFactory_instance)

