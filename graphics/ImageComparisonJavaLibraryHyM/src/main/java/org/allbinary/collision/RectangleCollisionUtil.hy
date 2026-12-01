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
; package org.allbinary.collision
(import __future__ [annotations])
(defclass RectangleCollisionUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] isCollision_j2_1 [rectangle point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (if (or (> (point.getX) (+ (int rectangle.x) (rectangle.getWidth))) (> (point.getY) (+ (int rectangle.y) (rectangle.getHeight))) (< (point.getX) rectangle.x) (< (point.getY) rectangle.y))
      (return False)
      (return True))
    None)
  (defn [staticmethod] isCollision_j2_2 [rectangle1 rectangle2]
    (return (RectangleCollisionUtil.isCollision rectangle1.x rectangle1.y (+ rectangle1.x rectangle1.width) (+ rectangle1.y rectangle1.height) rectangle2.x rectangle2.y (+ rectangle2.x rectangle2.width) (+ rectangle2.y rectangle2.height))))
  (defn [staticmethod] isCollision_j8 [rectX1 rectY1 rectX2 rectY2 rect2X1 rect2Y1 rect2X2 rect2Y2]
    (if (or (>= rect2X1 rectX2) (>= rect2Y1 rectY2) (<= rect2X2 rectX1) (<= rect2Y2 rectY1))
      (return False)
      (return True))
    None)
  (defn [staticmethod] isCollision [#* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Rectangle")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "GPoint")))))
      (return (RectangleCollisionUtil.isCollision_j2_1 #* args)))
    (when (= (len args) 2)
      (return (RectangleCollisionUtil.isCollision_j2_2 #* args)))
    (return ((getattr RectangleCollisionUtil (+ "isCollision_j" (str (len args)))) #* args))))

; from java.awt.Rectangle import Rectangle
; from org.allbinary.graphics.GPoint import GPoint

