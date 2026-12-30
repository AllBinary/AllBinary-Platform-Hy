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
; package org.allbinary.game.displayable.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass CanvasUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getKeyName [#^ int key]
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv commonPhoneStrings (CommonPhoneStrings.getInstance))
    (cond
      (= key Canvas.UP)
        (return commonPhoneStrings.UP)
      (= key Canvas.DOWN)
        (return commonPhoneStrings.DOWN)
      (= key Canvas.RIGHT)
        (return commonPhoneStrings.RIGHT)
      (= key Canvas.LEFT)
        (return commonPhoneStrings.LEFT)
      (= key Canvas.FIRE)
        (return commonPhoneStrings.FIRE))
    (return "UNKNOWN KEY")))

; from javax.microedition.lcdui.Canvas import Canvas
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings

