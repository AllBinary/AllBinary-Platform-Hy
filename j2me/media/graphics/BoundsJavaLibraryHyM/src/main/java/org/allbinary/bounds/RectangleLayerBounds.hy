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
; package org.allbinary.bounds
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.bounds.LayerBounds [LayerBounds])
(defclass [java_inherited_overloads] RectangleLayerBounds [LayerBounds]
  (defn __init__ [self #^ Rectangle rectangle]
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (. (super) (__init__ rectangle))
    None)
  (defn visit [self #^ BoundsVisitorInterface boundsVisitorInterface]
    (when (> (boundsVisitorInterface.getX) (self.rectangle.getMaxX))
      (boundsVisitorInterface.maxX))
    (when (> (boundsVisitorInterface.getY) (self.rectangle.getMaxY))
      (boundsVisitorInterface.maxY))
    (when (< (boundsVisitorInterface.getX) (. (self.rectangle.getPoint) (getX)))
      (boundsVisitorInterface.minX))
    (when (< (boundsVisitorInterface.getY) (. (self.rectangle.getPoint) (getY)))
      (boundsVisitorInterface.minY))
    None))

; from org.allbinary.graphics.Rectangle import Rectangle

