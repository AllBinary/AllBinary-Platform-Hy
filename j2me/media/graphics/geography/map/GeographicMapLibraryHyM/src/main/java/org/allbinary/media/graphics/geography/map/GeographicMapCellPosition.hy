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
; package org.allbinary.media.graphics.geography.map
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.CellPosition [CellPosition])
(defclass [java_inherited_overloads] GeographicMapCellPosition [CellPosition]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "point" None))
    (. (vars self) (setdefault "midPoint" None))
    None)
  (defn _init_fields [self]
    (when (not-in "point" (vars self))
      (setv self.point None))
    (when (not-in "midPoint" (vars self))
      (setv self.midPoint None))
    None)
  (defn __init__ [self #^ int column #^ int row #^ int columns #^ int rows #^ int width #^ int height]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (. (super) (__init__ column row columns rows))
    (__class__._init_fields self)
    (setv x (* (self.getColumn) width))
    (setv y (* (self.getRow) height))
    (setv pointFactory (PointFactory.getInstance))
    (setv self.point (pointFactory.createXY x y))
    (setv self.midPoint (pointFactory.createXY (if (and (<= (setx _jw (+ x (>> (int width) (& (int 1) 31)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ y (>> (int height) (& (int 1) 31)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn getPoint [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return self.point))
  (defn getMidPoint [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return self.midPoint))
  (defn setMidPoint [self #^ GPoint midPoint]
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv self.midPoint midPoint)
    None))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory

