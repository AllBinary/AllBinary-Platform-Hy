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
(import java.lang.JavaRuntimeStatic [java_divide])
(defclass PointHelper []
  (setv #^ float two 2.0)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getCenterPoint [rectangle]
    (import org.allbinary.input.automation.PointFactory [PointFactory])
    (setv x (+ (rectangle.getX) (java_divide (rectangle.getWidth) PointHelper.two)))
    (setv y (+ (rectangle.getY) (java_divide (rectangle.getHeight) PointHelper.two)))
    (return (PointFactory.getInstance (int x) (int y)))))

; from java.awt.Point import Point
; from java.awt.Rectangle import Rectangle

