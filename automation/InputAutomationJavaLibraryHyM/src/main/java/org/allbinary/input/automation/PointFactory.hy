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
; from java.awt.Point import Point
(import __future__ [annotations])
(defclass PointFactory []
  (setv #^ (get list (get list Point)) pointArray (lfor _ (range 3000) (* [None] 3000)))
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance [x y]
    (setv point (get (get PointFactory.pointArray x) y))
    (when (is point None)
      (setv (get (get PointFactory.pointArray x) y) (Point x y))
      (setv point (get (get PointFactory.pointArray x) y)))
    (return point)))


