; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.view
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.view.ViewPositionBase [ViewPositionBase])
(defclass [java_inherited_overloads] ViewPosition [ViewPositionBase]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "allbinaryLayer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.allbinaryLayer AllBinaryLayer.NULL_ALLBINARY_LAYER)
    None)
  (defn [staticmethod] getInstanceD []
    (return (ViewPosition 0 0 0)))
  (defn __init__ [self #^ int x #^ int y #^ int z]
    (__class__._java_defaults self)
    (. (super) (__init__ x y z))
    (__class__._init_fields self)
    None)
  (defn getX [self]
    (return (self.allbinaryLayer.getXP)))
  (defn getY [self]
    (return (self.allbinaryLayer.getYP)))
  (defn getZ [self]
    (return (self.allbinaryLayer.getZP)))
  (defn getX2 [self]
    (return (+ (self.getX) (self.allbinaryLayer.getWidth))))
  (defn getY2 [self]
    (return (+ (self.getY) (self.allbinaryLayer.getHeight))))
  (defn getZ2 [self]
    (return (int (+ (self.getZ) (self.allbinaryLayer.getDepth)))))
  (defn setAllbinaryLayer [self #^ object allbinaryLayer]
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (setv self.allbinaryLayer allbinaryLayer)
    None))

; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer

