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
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.form.PaintableForm [PaintableForm])
(defclass [java_inherited_overloads] ScrollSelectionForm [PaintableForm]
  (setv #^ object NULL_SCROLL_SELECTION_FORM None)
  (setv #^ object NULL_SCROLL_SELECTION_HORIZONTAL_FORM None)
  (setv #^ str INSIDE_FORM " inside form")
  (setv #^ str IS_IN_FORM "isInForm")
  (setv #^ str GET_SELECTED_INDEX "getSelectedIndexForPoint")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rectangleCollisionUtil" None))
    (. (vars self) (setdefault "border" 0))
    (. (vars self) (setdefault "halfBorder" 0))
    (. (vars self) (setdefault "buttonBasicColor" None))
    (. (vars self) (setdefault "scrollSelectionFormFormTypeItemIndexPaintable" None))
    (. (vars self) (setdefault "formTypeItemIndexDx" None))
    (. (vars self) (setdefault "paintable" None))
    (. (vars self) (setdefault "adjustedExtraBorder" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.math.RectangleCollisionUtil [RectangleCollisionUtil])
    (setv self.rectangleCollisionUtil (RectangleCollisionUtil.getInstance))
    (when (not-in "border" (vars self))
      (setv self.border 0))
    (when (not-in "halfBorder" (vars self))
      (setv self.halfBorder 0))
    (when (not-in "buttonBasicColor" (vars self))
      (setv self.buttonBasicColor None))
    (setv self.scrollSelectionFormFormTypeItemIndexPaintable (ItemIndexPaintable.getInstance))
    (setv self.formTypeItemIndexDx (ItemIndexDx.getInstance))
    (setv self.paintable (ItemPaintableFactory.getInstance))
    (when (not-in "adjustedExtraBorder" (vars self))
      (setv self.adjustedExtraBorder 0))
    None)
  (defn [staticmethod] createForm [#^ str title #^ (get list ABCustomItem) items #^ ItemPaintableFactory formPaintableFactory #^ int border #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.form.ItemPaintableFactory [ItemPaintableFactory])
    (import org.allbinary.graphics.form.PaintableForm [PaintableForm])
    (import org.allbinary.graphics.form.PaintableForm [PaintableForm])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (if (is formPaintableFactory (ItemPaintableFactory.getInstance))
        (return (ScrollSelectionForm title items formPaintableFactory border (- 3) backgroundBasicColor foregroundBasicColor))
        (do
          (setv commonStrings (CommonStrings.getInstance))
          (setv logUtil (LogUtil.getInstance))
          (logUtil.putF commonStrings.EXCEPTION logUtil commonStrings.EXCEPTION)
          (return (PaintableForm.getNullPaintableForm))))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (setv logUtil (LogUtil.getInstance))
        (logUtil.put commonStrings.EXCEPTION logUtil commonStrings.EXCEPTION e)
        (return (PaintableForm.getNullPaintableForm))))
    None)
  (defn [staticmethod] getNullScrollSelectionForm []
    (import org.allbinary.graphics.form.ItemPaintableFactory [ItemPaintableFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (is ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM (. (NullUtil.getInstance) NULL_OBJECT))
      (setv ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM (ScrollSelectionForm.createForm (. (StringUtil.getInstance) EMPTY_STRING) (* [None] 0) (ItemPaintableFactory.getInstance) 0 (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE))))
    (return ScrollSelectionForm.NULL_SCROLL_SELECTION_FORM))
  (defn [staticmethod] getNullScrollSelectionFormHorizontal []
    (import org.allbinary.graphics.form.ItemPaintableFactory [ItemPaintableFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (is ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM (. (NullUtil.getInstance) NULL_OBJECT))
      (setv ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM (ScrollSelectionForm.createForm (. (StringUtil.getInstance) EMPTY_STRING) (* [None] 0) (ItemPaintableFactory.getInstance) 0 (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE))))
    (return ScrollSelectionForm.NULL_SCROLL_SELECTION_HORIZONTAL_FORM))
  (defn __init__ [self #^ str title #^ (get list ABCustomItem) items #^ ItemPaintableFactory formPaintableFactory #^ int border #^ int adjustedExtraBorder #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (super) (__init__ title items backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (setv self.adjustedExtraBorder adjustedExtraBorder)
    (setv self.buttonBasicColor foregroundBasicColor)
    (setv self.border border)
    (setv self.halfBorder (>> (int border) (& (int 1) 31)))
    (setv self.paintable (formPaintableFactory.getInstanceItemPaintable self))
    None)
  (defn init [self #^ Rectangle rectangle #^ FormType formType]
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalPaintable [ScrollSelectionFormTempHorizontalPaintable])
    (import org.allbinary.graphics.form.ScrollSelectionFormTempHorizontalDx [ScrollSelectionFormTempHorizontalDx])
    (import org.allbinary.graphics.form.ScrollSelectionFormVerticalPaintable [ScrollSelectionFormVerticalPaintable])
    (import org.allbinary.graphics.form.ScrollSelectionFormVericalDx [ScrollSelectionFormVericalDx])
    (import org.allbinary.graphics.form.ScrollSelectionFormHorizontalPaintable [ScrollSelectionFormHorizontalPaintable])
    (import org.allbinary.graphics.form.ScrollSelectionFormHorizontalDx [ScrollSelectionFormHorizontalDx])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (java_super_call (super) "init" rectangle formType)
    (setv formTypeFactory (FormTypeFactory.getInstance))
    (cond
      (is formType formTypeFactory.HORIZONTAL_FORM)
        (do
          (setv self.scrollSelectionFormFormTypeItemIndexPaintable (ScrollSelectionFormHorizontalPaintable self))
          (setv self.formTypeItemIndexDx (ScrollSelectionFormHorizontalDx self)))
      (is formType formTypeFactory.VERTICAL_CENTER_FORM)
        (do
          (setv self.scrollSelectionFormFormTypeItemIndexPaintable (ScrollSelectionFormVerticalPaintable self))
          (setv self.formTypeItemIndexDx (ScrollSelectionFormVericalDx self)))
      (is formType formTypeFactory.TEMP_HORIZONTAL_FORM)
        (do
          (setv self.scrollSelectionFormFormTypeItemIndexPaintable (ScrollSelectionFormTempHorizontalPaintable self))
          (setv self.formTypeItemIndexDx (ScrollSelectionFormTempHorizontalDx self)))
      (is formType formTypeFactory.NULL_FORM_TYPE)
        None
      True
        (raise (Exception formTypeFactory.UNK)))
    None)
  (defn paintItemHorizontal [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv width (item.getMinimumWidth))
    (return (if (and (<= (setx _jw (+ x width self.border)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn paintItemVertical [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv height (item.getMinimumHeight))
    (return (if (and (<= (setx _jw (+ y height self.border)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn paintItemTempHorizontal [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return 0))
  (defn getSelectedIndexForPointHorizontalDx [self #^ int index #^ ABCustomItem item #^ int dx #^ int dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (if (and (<= (setx _jw (- dx self.halfBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getSelectedIndexForPointVerticalDx [self #^ int index #^ ABCustomItem item #^ int dx #^ int dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (if (and (<= (setx _jw (+ dx (self.getDiffX item))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getSelectedIndexForPointTempHorizontalDx [self #^ int index #^ ABCustomItem item #^ int dx #^ int dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (if (and (<= (setx _jw (+ dx (self.getDiffX item))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn append [self #^ ABCustomItem item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (java_super_call (super) "append" item)))
  (defn getSelectedItem [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv index (self.getSelectedIndexForPoint point))
    (if (!= index (- 1))
      (return (self.get index))
      (return (ABCustomItem.getNullInstance)))
    None)
  (defn getItemIndex [self #^ ABCustomItem item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv nextItem None)
    (setv size (self.size))
    (for [index (range 0 size)]
      (setv nextItem (self.get index))
      (when (is nextItem item)
        (return index)))
    (return (- 1)))
  (defn getStartIndex [self]
    (return 0))
  (defn getSelectedIndexForPoint [self #^ GPoint point]
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv start (self.getStartIndex))
    (setv size (self.size))
    (setv dx (self.getDx))
    (setv dy (self.getDy))
    (setv formTypeFactory (FormTypeFactory.getInstance))
    (setv commonLabels (CommonLabels.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append commonLabels.START_LABEL)
    (stringBuffer.appendint start)
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append commonLabels.TOTAL_LABEL)
    (stringBuffer.appendint size)
    (self.logUtil.putF (str stringBuffer) self ScrollSelectionForm.GET_SELECTED_INDEX)
    (setv item None)
    (setv width 0)
    (setv height 0)
    (setv diffX 0)
    (for [index (range start size)]
      (setv item (self.get index))
      (setv width (item.getMinimumWidth))
      (setv height (item.getMinimumHeight))
      (setv diffX (self.formTypeItemIndexDx.getDx index item dx dy))
      (when (self.rectangleCollisionUtil.isInside diffX (if (and (<= (setx _jw (- dy self.halfBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ diffX width self.border)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ dy height self.halfBorder 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (point.getX) (point.getY))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append commonLabels.ITEM_LABEL)
        (stringBuffer.append (item.getLabel))
        (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
        (stringBuffer.append commonLabels.INDEX_LABEL)
        (stringBuffer.appendint index)
        (self.logUtil.putF (str stringBuffer) self ScrollSelectionForm.GET_SELECTED_INDEX)
        (return index))
      (cond
        (is self.formType formTypeFactory.HORIZONTAL_FORM)
          (do
            (setv dx (if (and (<= (setx _jw (+ dx width self.border)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (when (> dx (self.rectangle.getMaxX))
              (break)))
        (is self.formType formTypeFactory.VERTICAL_CENTER_FORM)
          (do
            (setv dy (if (and (<= (setx _jw (+ dy height self.border)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
            (when (> dy (self.rectangle.getMaxY))
              (break)))
        (is self.formType formTypeFactory.NULL_FORM_TYPE)
          None
        True
          (raise (Exception formTypeFactory.UNK))))
    (return (- 1)))
  (defn processInputKey [self #^ int gameKeyCode]
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import javax.microedition.lcdui.Canvas [Canvas])
    (setv formTypeFactory (FormTypeFactory.getInstance))
    (when (= (self.size) 0)
      (return (- 1)))
    (setv index (self.getSelectedIndex))
    (cond
      (or (is self.formType formTypeFactory.HORIZONTAL_FORM) (is self.formType formTypeFactory.TEMP_HORIZONTAL_FORM))
        (cond
          (= gameKeyCode Canvas.RIGHT)
            (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648)))
          (= gameKeyCode Canvas.LEFT)
            (setv index (if (!= index (- 2147483648)) (- index 1) 2147483647)))
      (is self.formType formTypeFactory.VERTICAL_CENTER_FORM)
        (cond
          (= gameKeyCode Canvas.DOWN)
            (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648)))
          (= gameKeyCode Canvas.UP)
            (setv index (if (!= index (- 2147483648)) (- index 1) 2147483647)))
      (is self.formType formTypeFactory.NULL_FORM_TYPE)
        None
      True
        (raise (Exception formTypeFactory.UNK)))
    (setv max (if (and (<= (setx _jw (- (self.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (cond
      (< index 0)
        (self.setSelectedIndex 0)
      (> index max)
        (self.setSelectedIndex max)
      True
        (self.setSelectedIndex index))
    (return (- 1)))
  (defn isInForm [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (self.rectangleCollisionUtil.isInside self.x (if (and (<= (setx _jw (- self.y self.halfBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (+ (self.rectangle.getMaxX) self.border) (+ (self.rectangle.getMaxY) self.border) (point.getX) (point.getY))
      (self.logUtil.putF (str (. (StringMaker) (append (. (StringUtil.getInstance) (toString point))) (append ScrollSelectionForm.INSIDE_FORM))) self ScrollSelectionForm.IS_IN_FORM)
      (return True))
    (return False))
  (defn paintItem [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (item.paintXY graphics x y)
    (setv width (item.getMinimumWidth))
    (setv height (item.getMinimumHeight))
    (graphics.setColor (int (self.getButtonBasicColor)))
    (setv adjustedBorder 3)
    (graphics.drawRect (if (and (<= (setx _jw (- x self.halfBorder adjustedBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- y self.halfBorder adjustedBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ width self.border self.adjustedExtraBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (+ height self.border self.adjustedExtraBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (return (self.scrollSelectionFormFormTypeItemIndexPaintable.paint graphics index item x y)))
  (defn paintUnselectedItem [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (graphics.setColor (int (self.getButtonBasicColor)))
    (item.paintUnselected graphics x y)
    (return (self.scrollSelectionFormFormTypeItemIndexPaintable.paint graphics index item x y)))
  (defn getDiffX [self #^ ABCustomItem item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return 0))
  (defn getDx [self]
    (return self.x))
  (defn getDy [self]
    (return self.y))
  (defn setButtonBasicColor [self #^ BasicColor buttonBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (setv self.buttonBasicColor buttonBasicColor)
    None)
  (defn getButtonBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (return self.buttonBasicColor)))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.math.RectangleCollisionUtil import RectangleCollisionUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.graphics.form.ItemPaintableFactory [ItemPaintableFactory])
(import org.allbinary.graphics.form.ItemIndexPaintable [ItemIndexPaintable])
(import org.allbinary.graphics.form.ItemIndexDx [ItemIndexDx])
(defn _ScrollSelectionForm_NULL_SCROLL_SELECTION_FORM []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static ScrollSelectionForm "NULL_SCROLL_SELECTION_FORM" _ScrollSelectionForm_NULL_SCROLL_SELECTION_FORM)
(defn _ScrollSelectionForm_NULL_SCROLL_SELECTION_HORIZONTAL_FORM []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static ScrollSelectionForm "NULL_SCROLL_SELECTION_HORIZONTAL_FORM" _ScrollSelectionForm_NULL_SCROLL_SELECTION_HORIZONTAL_FORM)

