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
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.form.item.ABTextItem [ABTextItem])
(defclass [java_inherited_overloads] SelectableTextItem [ABTextItem]
  (defn __init__ [self label layout altText backgroundBasicColor foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ label layout altText backgroundBasicColor foregroundBasicColor))
    None)
  (defn isFocusable [self]
    (return True))
  (defn paintXY [self graphics x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (setv stringComponent (self.getLabelStringComponent))
    (when (is-not stringComponent None)
      (graphics.setColor (int (stringComponent.getForegroundBasicColor))))
    (graphics.drawString (self.getLabel) (+ x 2) y 0)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor

