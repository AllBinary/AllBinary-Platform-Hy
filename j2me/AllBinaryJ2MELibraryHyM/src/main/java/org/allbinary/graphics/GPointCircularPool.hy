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
(import org.allbinary.logic.util.cache.BaseCircularPool [BaseCircularPool])
(defclass [java_inherited_overloads] GPointCircularPool [BaseCircularPool]
  (defn __init__ [self size]
    (import org.allbinary.graphics.CustomGPoint [CustomGPoint])
    (import org.allbinary.util.CircularIndexUtil [CircularIndexUtil])
    (. (super) (__init__))
    (setv self.circularIndexUtil (CircularIndexUtil.createInstance size))
    (setv self.OBJECT_ARRAY (* [None] size))
    (for [index (range (- size 1) (- 0 1) (- 1))]
      (setv (get self.OBJECT_ARRAY index) (CustomGPoint.getInstance3 0 0)))
    None))

; from org.allbinary.util.CircularIndexUtil import CircularIndexUtil

