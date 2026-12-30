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
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.GPoint [GPoint])
(defclass [java_inherited_overloads] CustomGPoint [GPoint]
  (setv #^ CustomGPoint NULL_CUSTOM_POINT None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "cx" 0))
    (. (vars self) (setdefault "cy" 0))
    (. (vars self) (setdefault "cz" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "cx" (vars self))
      (setv self.cx 0))
    (when (not-in "cy" (vars self))
      (setv self.cy 0))
    (when (not-in "cz" (vars self))
      (setv self.cz 0))
    None)
  (defn [staticmethod] getInstance [#^ GPoint point]
    (return (CustomGPoint (point.getX) (point.getY) (point.getZ))))
  (defn [staticmethod] getInstance3 [#^ int x #^ int y]
    (return (CustomGPoint x y 3)))
  (defn __init__ [self #^ int x #^ int y #^ int z]
    (__class__._java_defaults self)
    (. (super) (__init__ x y z))
    (__class__._init_fields self)
    None)
  (defn setX [self #^ int x]
    (setv self.cx x)
    None)
  (defn getX [self]
    (return self.cx))
  (defn setY [self #^ int y]
    (setv self.cy y)
    None)
  (defn getY [self]
    (return self.cy))
  (defn setZ [self #^ int z]
    (setv self.cz z)
    None)
  (defn getZ [self]
    (return self.cz)))

(defn _CustomGPoint_NULL_CUSTOM_POINT []
  (return (CustomGPoint 0 0 0)))

(lazy_static CustomGPoint "NULL_CUSTOM_POINT" _CustomGPoint_NULL_CUSTOM_POINT)

