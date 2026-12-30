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
; package org.allbinary.game.ag.layer.hud.basic.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.ag.layer.hud.basic.NumberStringHud [NumberStringHud])
(defclass [java_inherited_overloads] ScoreHudWidget [NumberStringHud]
  (defn [staticmethod] getInstance [#^ int maxscore #^ int location #^ int direction]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (return (ScoreHudWidget maxscore location direction 2 (. (BasicColorFactory.getInstance) GREY))))
  (defn __init__ [self #^ int maxscore #^ int location #^ int direction #^ int bufferZone #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ "Pts " maxscore location direction bufferZone basicColor))
    (setv self.updateMaxHeight 14)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv font (graphics.getFont))
    (setv self.updateMaxWidth (* (font.getSize) 5))
    (java_super_call (super) "updateMeasurement" graphics)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory

