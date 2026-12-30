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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BaseMenuBehavior []
  (setv #^ BaseMenuBehavior instance None)
  (defn [staticmethod] getInstance []
    (return BaseMenuBehavior.instance))
  (defn onDisplayChangeEvent [self #^ AllBinaryGameCanvas allBinaryGameCanvas #^ DisplayChangeEvent displayChangeEvent]
    (import org.allbinary.graphics.displayable.event.DisplayChangeEvent [DisplayChangeEvent])
    None)
  (defn initSpecialPaint [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (allBinaryGameCanvas.setNonBotPaintableP (NullPaintable.getInstance))
    None)
  (defn initMenu [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn updateMenu [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn popupMenu [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None)
  (defn closeMenu [self #^ AllBinaryGameCanvas allBinaryGameCanvas]
    None))

; from org.allbinary.graphics.displayable.event.DisplayChangeEvent import DisplayChangeEvent
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
(defn _BaseMenuBehavior_instance []
  (return (BaseMenuBehavior)))

(lazy_static BaseMenuBehavior "instance" _BaseMenuBehavior_instance)

