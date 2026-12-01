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
; package org.allbinary.game.paint
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.paint.ColorFillPaintable [ColorFillPaintable])
(defclass [java_inherited_overloads] OverScanColorFillPaintable [ColorFillPaintable]
  (defn __init__ [self basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ basicColor))
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.setColor self.colorP)
    (graphics.fillRect (- (graphics.getClipX)) (- (graphics.getClipY)) (+ (self.displayInfoSingleton.getLastWidth) (* (graphics.getClipX) 2)) (+ (self.displayInfoSingleton.getLastHeight) (* (graphics.getClipY) 2)))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor

