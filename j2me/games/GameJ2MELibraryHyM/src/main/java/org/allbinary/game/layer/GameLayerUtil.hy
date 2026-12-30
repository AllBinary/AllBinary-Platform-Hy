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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass GameLayerUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] isOnScreen [#^ AllBinaryLayer layer]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv viewPosition (layer.getViewPosition))
    (return (GameLayerUtil.isInside (viewPosition.getX) (viewPosition.getY) (viewPosition.getX2) (viewPosition.getY2) 0 0 (displayInfo.getLastWidth) (displayInfo.getLastHeight))))
  (defn [staticmethod] isInside [#^ int rectX1 #^ int rectY1 #^ int rectX2 #^ int rectY2 #^ int rect2X1 #^ int rect2Y1 #^ int rect2X2 #^ int rect2Y2]
    (if (and (> rectX1 rect2X1) (< rectX2 rect2X2) (> rectY1 rect2Y1) (< rectY2 rect2Y2))
      (return True)
      (return False))
    None))

; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

