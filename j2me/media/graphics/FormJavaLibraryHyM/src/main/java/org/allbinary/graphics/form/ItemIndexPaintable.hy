; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ItemIndexPaintable []
  (setv #^ ItemIndexPaintable instance None)
  (defn [staticmethod] getInstance []
    (return ItemIndexPaintable.instance))
  (defn paint [self graphics index item dx dy]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return 0)))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
(defn _ItemIndexPaintable_instance []
  (return (ItemIndexPaintable)))

(lazy_static ItemIndexPaintable "instance" _ItemIndexPaintable_instance)

