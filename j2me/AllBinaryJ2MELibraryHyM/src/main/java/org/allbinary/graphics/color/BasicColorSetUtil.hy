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
; package org.allbinary.graphics.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicColorSetUtil []
  (setv #^ BasicColorSetUtil instance None)
  (defn [staticmethod] getInstance []
    (return BasicColorSetUtil.instance))
  (defn __init__ [self]
    None)
  (defn setBasicColorP [self graphics basicColor]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.setColor (int basicColor))
    None)
  (defn setBasicColorP3 [self graphics basicColor value]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.setColor value)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
(defn _BasicColorSetUtil_instance []
  (return (BasicColorSetUtil)))

(lazy_static BasicColorSetUtil "instance" _BasicColorSetUtil_instance)

