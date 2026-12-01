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
; package org.allbinary.graphics.font
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass MyFontProcessor []
  (setv #^ MyFontProcessor instance None)
  (defn [staticmethod] defaultCharWidth [font]
    (import javax.microedition.lcdui.Font [Font])
    (return (font.charWidth "C")))
  (defn [staticmethod] defaultStringWidth [font size]
    (import javax.microedition.lcdui.Font [Font])
    (return (* (MyFontProcessor.defaultCharWidth font) size)))
  (defn [staticmethod] getInstance []
    (return MyFontProcessor.instance))
  (defn process [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
(defn _MyFontProcessor_instance []
  (return (MyFontProcessor)))

(lazy_static MyFontProcessor "instance" _MyFontProcessor_instance)

