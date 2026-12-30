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
; package org.allbinary.game.layer.hud.basic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.graphics.hud.BasicHud [BasicHud])
;super.paint(graphics, positionString, currentPostString, offset2, offset);
(defclass [java_inherited_overloads] PositionWidget [BasicHud]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "position" 0))
    (. (vars self) (setdefault "positionString" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (not-in "position" (vars self))
      (setv self.position 0))
    (setv self.positionString (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self #^ int position #^ int location #^ int direction #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ location direction 2 basicColor))
    (__class__._init_fields self)
    (setv self.updateMaxHeight 10)
    (setv self.updateMaxWidth 40)
    None)
  (defn get [self]
    (return self.position))
  (defn set [self #^ int position]
    (setv self.position position)
    (setv self.positionString (PositionWidget.toString (self.get)))
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintString" graphics self.positionString)
    None)
  (defn [staticmethod] toString [#^ int position]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (java_str position))
    (cond
      (= position 1)
        (stringBuffer.append "st")
      (= position 2)
        (stringBuffer.append "nd")
      (= position 3)
        (stringBuffer.append "rd")
      True
        (stringBuffer.append "th"))
    (return (str stringBuffer))))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.graphics.color.BasicColor import BasicColor

