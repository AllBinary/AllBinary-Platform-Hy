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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameKeyUtil []
  (setv #^ GameKeyUtil instance None)
  (defn isDirectionKey [self key]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (if (or (= key Canvas.UP) (= key Canvas.DOWN) (= key Canvas.LEFT) (= key Canvas.RIGHT))
      (return True)
      (return False))
    None)
  (defn [staticmethod] getInstance []
    (return GameKeyUtil.instance)))

; from javax.microedition.lcdui.Canvas import Canvas
(defn _GameKeyUtil_instance []
  (return (GameKeyUtil)))

(lazy_static GameKeyUtil "instance" _GameKeyUtil_instance)

