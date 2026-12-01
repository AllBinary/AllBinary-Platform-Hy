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
(defclass RectangleCollisionPointUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] allPointsInside [rectX1 rectY1 rectX2 rectY2 list_]
    (import org.allbinary.math.RectangleCollisionUtil [RectangleCollisionUtil])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
    (setv point None)
    (setv index (list_.size))
    (while (>= (setx index (- index 1)) 0)
      (setv point (get list_.objectArray index))
      (when (not (rectangleCollisionUtil.isInside rectX1 rectY1 rectX2 rectY2 (point.getX) (point.getY)))
        (return False)))
    (return True))
  (defn [staticmethod] allPointsInsideCell [rectX1 rectY1 rectX2 rectY2 list_ xCellSize yCellSize]
    (import org.allbinary.math.RectangleCollisionUtil [RectangleCollisionUtil])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
    (setv point None)
    (setv index (list_.size))
    (while (>= (setx index (- index 1)) 0)
      (setv point (get list_.objectArray index))
      (when (not (rectangleCollisionUtil.isInside rectX1 rectY1 rectX2 rectY2 (* (point.getX) xCellSize) (* (point.getY) yCellSize)))
        (return False)))
    (return True)))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.util.BasicArrayList import BasicArrayList

