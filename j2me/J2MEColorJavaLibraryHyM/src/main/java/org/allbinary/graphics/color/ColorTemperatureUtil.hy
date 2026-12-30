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
(defclass ColorTemperatureUtil []
  (setv #^ ColorTemperatureUtil instance None)
  (defn _init_fields [self]
    (setv self.basicColorFactory (BasicColorFactory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ColorTemperatureUtil.instance))
  (defn getBasicColor [self #^ int thirdTemp]
    (setv basicColor self.basicColorFactory.RED)
    (cond
      (> thirdTemp 3700)
        (setv basicColor self.basicColorFactory.PURPLE)
      (> thirdTemp 3200)
        (setv basicColor self.basicColorFactory.BLUE)
      (> thirdTemp 2700)
        (setv basicColor self.basicColorFactory.PUCE)
      (> thirdTemp 2200)
        (setv basicColor self.basicColorFactory.WHITE)
      (> thirdTemp 1700)
        (setv basicColor self.basicColorFactory.GREEN)
      (> thirdTemp 1200)
        (setv basicColor self.basicColorFactory.YELLOW)
      (> thirdTemp 700)
        (setv basicColor self.basicColorFactory.ORANGE))
    (return basicColor)))

(import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
(defn _ColorTemperatureUtil_instance []
  (return (ColorTemperatureUtil)))

(lazy_static ColorTemperatureUtil "instance" _ColorTemperatureUtil_instance)

