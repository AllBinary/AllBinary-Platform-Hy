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
(defclass GameLayerUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] isOnScreen [layer]
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.view.ViewPositionBase [ViewPositionBase])
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv viewPosition (layer.getViewPosition))
    (return (GameLayerUtil.isInside (viewPosition.getX) (viewPosition.getY) (viewPosition.getX2) (viewPosition.getY2) 0 0 (displayInfo.getLastWidth) (displayInfo.getLastHeight))))
  (defn [staticmethod] isInside [rectX1 rectY1 rectX2 rectY2 rect2X1 rect2Y1 rect2X2 rect2Y2]
    (if (and (> rectX1 rect2X1) (< rectX2 rect2X2) (> rectY1 rect2Y1) (< rectY2 rect2Y2))
      (return True)
      (return False))
    None))

; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.view.ViewPositionBase import ViewPositionBase

