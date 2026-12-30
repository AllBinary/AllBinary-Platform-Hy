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
; package org.allbinary.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass RectangleCollisionPointUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] allPointsInside [#^ int rectX1 #^ int rectY1 #^ int rectX2 #^ int rectY2 #^ BasicArrayList list_]
    (import org.allbinary.math.RectangleCollisionUtil [RectangleCollisionUtil])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
    (setv point None)
    (setv index (list_.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv point (get list_.objectArray index))
      (when (not (rectangleCollisionUtil.isInside rectX1 rectY1 rectX2 rectY2 (point.getX) (point.getY)))
        (return False)))
    (return True))
  (defn [staticmethod] allPointsInsideCell [#^ int rectX1 #^ int rectY1 #^ int rectX2 #^ int rectY2 #^ BasicArrayList list_ #^ int xCellSize #^ int yCellSize]
    (import org.allbinary.math.RectangleCollisionUtil [RectangleCollisionUtil])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
    (setv point None)
    (setv index (list_.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv point (get list_.objectArray index))
      (when (not (rectangleCollisionUtil.isInside rectX1 rectY1 rectX2 rectY2 (* (point.getX) xCellSize) (* (point.getY) yCellSize)))
        (return False)))
    (return True)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.util.BasicArrayList import BasicArrayList

