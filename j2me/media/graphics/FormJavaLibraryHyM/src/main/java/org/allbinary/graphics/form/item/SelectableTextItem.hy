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
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.item.ABTextItem [ABTextItem])
(defclass [java_inherited_overloads] SelectableTextItem [ABTextItem]
  (defn __init__ [self #^ str label #^ int layout #^ str altText #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ label layout altText backgroundBasicColor foregroundBasicColor))
    None)
  (defn isFocusable [self]
    (return True))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (setv stringComponent (self.getLabelStringComponent))
    (when (is-not stringComponent None)
      (graphics.setColor (int (stringComponent.getForegroundBasicColor))))
    (graphics.drawString (self.getLabel) (if (and (<= (setx _jw (+ x 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) y 0)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor

