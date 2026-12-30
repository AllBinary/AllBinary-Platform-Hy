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
; package org.allbinary.game.paint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ColorFillPaintableFactory []
  (setv #^ ColorFillPaintableFactory instance None)
  (defn [staticmethod] getInstance_j0 []
    (return ColorFillPaintableFactory.instance))
  (defn getInstance_j2 [self #^ BasicColor basicColor #^ bool forThreedCanvas]
    (import org.allbinary.game.paint.ColorFillPaintable [ColorFillPaintable])
    (import org.allbinary.game.paint.OverScanColorFillPaintable [OverScanColorFillPaintable])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.system.os.GenericOperatingSystem [GenericOperatingSystem])
    (import org.allbinary.logic.system.os.OperatingSystemFactory [OperatingSystemFactory])
    (setv operatingSystem (. (OperatingSystemFactory.getInstance) (getOperatingSystemInstance)))
    (if (java_predicate operatingSystem "isOverScan")
      (return (OverScanColorFillPaintable basicColor))
      (return (ColorFillPaintable basicColor)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.system.os.GenericOperatingSystem import GenericOperatingSystem
; from org.allbinary.logic.system.os.OperatingSystemFactory import OperatingSystemFactory
(defn _ColorFillPaintableFactory_instance []
  (return (ColorFillPaintableFactory)))

(lazy_static ColorFillPaintableFactory "instance" _ColorFillPaintableFactory_instance)

