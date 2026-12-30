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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.paint.Paintable [Paintable])
(defclass [java_inherited_overloads] TouchButtonsMappingPaintable [Paintable]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "foregroundColor" 0))
    (. (vars self) (setdefault "paintableTable" None))
    (. (vars self) (setdefault "touchButtonLocationHelper" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "foregroundColor" (vars self))
      (setv self.foregroundColor 0))
    (setv self.paintableTable (lfor _ (range 0) (* [None] 0)))
    (setv self.touchButtonLocationHelper (TouchButtonLocationHelper))
    None)
  (defn __init__ [self #^ BasicColor basicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.foregroundColor (int basicColor))
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv self.paintableTable (self.createPaintableTable))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self "updateRectangle" e)))
    None)
  (defn createPaintableTable [self]
    (import org.allbinary.input.motion.button.CommonButtons [CommonButtons])
    (import org.allbinary.input.motion.button.TouchButton [TouchButton])
    (import org.allbinary.input.motion.button.BasicTouchInputFactory [BasicTouchInputFactory])
    (import org.allbinary.input.motion.button.TouchButtonBlankResource [TouchButtonBlankResource])
    (import org.allbinary.graphics.CellPositionFactory [CellPositionFactory])
    (setv totalColumns (self.touchButtonLocationHelper.getTotalColumns))
    (setv totalRows (self.touchButtonLocationHelper.getTotalRows))
    (setv paintableTable (lfor _ (range totalColumns) (* [None] totalRows)))
    (setv cellPositionFactory (CellPositionFactory.getInstance))
    (setv commonButtons (CommonButtons.getInstance))
    (for [index (range (if (and (<= (setx _jw (- totalColumns 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (for [rowIndex (range (if (and (<= (setx _jw (- totalRows 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (. (get self.paintableTable index) (__setitem__ rowIndex (TouchButton.createButton (. (BasicTouchInputFactory.getInstance) NONE) (TouchButtonBlankResource.getInstance) commonButtons.NORMAL_BUTTON (cellPositionFactory.getInstanceColRow index rowIndex) (self.touchButtonLocationHelper.getColumnsRemainderHalf) (self.touchButtonLocationHelper.getRowsRemainderHalf))))))
    (return paintableTable))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (setv totalColumns (self.touchButtonLocationHelper.getTotalColumns))
    (setv totalRows (self.touchButtonLocationHelper.getTotalRows))
    (for [index (range (if (and (<= (setx _jw (- totalColumns 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (for [rowIndex (range (if (and (<= (setx _jw (- totalRows 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (. (get (get self.paintableTable index) rowIndex) (paint graphics))))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.CellPositionFactory import CellPositionFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.input.motion.button.TouchButtonLocationHelper [TouchButtonLocationHelper])

