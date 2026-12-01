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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.displayable.canvas.BaseMenuBehavior [BaseMenuBehavior])
(defclass [java_inherited_overloads] InGameMenuBehavior [BaseMenuBehavior]
  (setv #^ InGameMenuBehavior instanceC None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return InGameMenuBehavior.instanceC))
  (defn onDisplayChangeEvent [self allBinaryGameCanvas displayChangeEvent]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    (allBinaryGameCanvas.updateMenuFromEvent displayChangeEvent)
    None)
  (defn initSpecialPaint [self allBinaryGameCanvas]
    (import org.allbinary.game.displayable.canvas.GameCanvasNonBotPaintable [GameCanvasNonBotPaintable])
    (allBinaryGameCanvas.setNonBotPaintableP (GameCanvasNonBotPaintable allBinaryGameCanvas))
    None)
  (defn initMenu [self allBinaryGameCanvas]
    (allBinaryGameCanvas.initMenu2)
    None)
  (defn updateMenu [self allBinaryGameCanvas]
    (allBinaryGameCanvas.initMenu2)
    None)
  (defn popupMenu [self allBinaryGameCanvas]
    (allBinaryGameCanvas.popupMenu2)
    None)
  (defn closeMenu [self allBinaryGameCanvas]
    (allBinaryGameCanvas.closeMenu2)
    None))

; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
(defn _InGameMenuBehavior_instanceC []
  (return (InGameMenuBehavior)))

(lazy_static InGameMenuBehavior "instanceC" _InGameMenuBehavior_instanceC)

