; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BaseMenuBehavior []
  (setv #^ BaseMenuBehavior instance None)
  (defn [staticmethod] getInstance []
    (return BaseMenuBehavior.instance))
  (defn onDisplayChangeEvent [self allBinaryGameCanvas displayChangeEvent]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    None)
  (defn initSpecialPaint [self allBinaryGameCanvas]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (allBinaryGameCanvas.setNonBotPaintableP (NullPaintable.getInstance))
    None)
  (defn initMenu [self allBinaryGameCanvas]
    None)
  (defn updateMenu [self allBinaryGameCanvas]
    None)
  (defn popupMenu [self allBinaryGameCanvas]
    None)
  (defn closeMenu [self allBinaryGameCanvas]
    None))

; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
(defn _BaseMenuBehavior_instance []
  (return (BaseMenuBehavior)))

(lazy_static BaseMenuBehavior "instance" _BaseMenuBehavior_instance)

