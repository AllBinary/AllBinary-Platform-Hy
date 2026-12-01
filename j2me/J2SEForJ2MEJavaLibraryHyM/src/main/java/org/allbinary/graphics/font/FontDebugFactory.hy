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
; package org.allbinary.graphics.font
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FontDebugFactory []
  (setv #^ FontDebugFactory instance None)
  (defn [staticmethod] getInstance []
    (return FontDebugFactory.instance))
  (defn setFont [self font graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.setFont font)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
(defn _FontDebugFactory_instance []
  (return (FontDebugFactory)))

(lazy_static FontDebugFactory "instance" _FontDebugFactory_instance)

