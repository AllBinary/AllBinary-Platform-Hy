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
; package org.allbinary.input.automation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from java.awt.Point import Point
(defclass PointFactory []
  (setv #^ (get list (get list Point)) pointArray (lfor _ (range 3000) (* [None] 3000)))
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [#^ int x #^ int y]
    (setv point (get (get PointFactory.pointArray x) y))
    (when (is point None)
      (setv point (or (. (setx _ja1 (get PointFactory.pointArray x)) (__setitem__ (setx _ji1 y) (setx _jv1 (Point x y)))) _jv1)))
    (return point)))


