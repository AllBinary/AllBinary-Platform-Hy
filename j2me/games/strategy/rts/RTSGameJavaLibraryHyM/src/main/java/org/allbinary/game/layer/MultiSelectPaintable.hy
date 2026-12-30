; 
; AllBinary Open License Version 1 
; Copyright (c) 2003 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.layer.SelectionHudPaintable [SelectionHudPaintable])
(defclass [java_inherited_overloads] MultiSelectPaintable [SelectionHudPaintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rootNameList" None))
    (. (vars self) (setdefault "totalCharArray" None))
    (. (vars self) (setdefault "rootNamesString" None))
    (. (vars self) (setdefault "TOTAL" None))
    (. (vars self) (setdefault "backgroundColor_pMultiSelectPaintable" 0))
    (. (vars self) (setdefault "totalWidth" 0))
    (. (vars self) (setdefault "textLine2Y" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv self.rootNameList (BasicArrayListD))
    (setv self.totalCharArray (. (NullUtil.getInstance) NULL_CHAR_ARRAY))
    (setv self.rootNamesString (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.TOTAL "Total Selected: ")
    (setv self.backgroundColor_pMultiSelectPaintable (int (. (BasicColorFactory.getInstance) GREY)))
    (when (not-in "totalWidth" (vars self))
      (setv self.totalWidth 0))
    (when (not-in "textLine2Y" (vars self))
      (setv self.textLine2Y 0))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "updateMeasurement" graphics)
    (setv font (graphics.getFont))
    (setv self.totalWidth (font.stringWidth self.TOTAL))
    (setv self.textLine2Y (+ self.y (font.getHeight)))
    None)
  (defn update [self #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.clear)
    (setv size (list_.size))
    (setv self.totalCharArray (. (self.getPrimitiveLongUtil) (getCharArray size)))
    (for [index (range (if (and (<= (setx _jw (- (list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv rtsLayer (list_.get index))
      (when (not (self.rootNameList.contains (rtsLayer.getRootName)))
        (self.rootNameList.add (rtsLayer.getRootName))))
    (setv COMMA_SEP (. (CommonSeps.getInstance) COMMA_SEP))
    (setv stringBuffer (StringMaker))
    (for [index (range (if (and (<= (setx _jw (- (self.rootNameList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv rootName (self.rootNameList.get index))
      (stringBuffer.append rootName)
      (when (!= index 0)
        (stringBuffer.append COMMA_SEP)))
    (setv self.rootNamesString (str stringBuffer))
    None)
  (defn clear [self]
    (self.rootNameList.clear)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.setColor self.backgroundColor_pMultiSelectPaintable)
    (graphics.drawRect (self.getX) self.y (self.getWidth) (self.getHeight))
    (graphics.setColor (self.getColor))
    (graphics.drawString self.TOTAL self.textX self.y 0)
    (graphics.drawChars self.totalCharArray 0 (. (self.getPrimitiveLongUtil) (getCurrentTotalDigits)) (if (and (<= (setx _jw (+ self.textX self.totalWidth)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) self.y 0)
    (graphics.drawString self.rootNamesString self.textX self.textLine2Y 0)
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.NullUtil import NullUtil

