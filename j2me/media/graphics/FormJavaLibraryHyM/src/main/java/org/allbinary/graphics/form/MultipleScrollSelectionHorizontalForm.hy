; Generated Code Do Not Modify
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
(defclass [java_inherited_overloads] MultipleScrollSelectionHorizontalForm [#* (java_bases ScrollSelectionForm UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "rectPaintable" None))
    (. (vars self) (setdefault "multipleScrollSelectionHorizontalFormTypeItemIndexPaintable" None))
    (. (vars self) (setdefault "backgroundColor" 0))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "logged" False))
    (. (vars self) (setdefault "fontHeight" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (import org.allbinary.graphics.paint.NullPaintable [NullPaintable])
    (setv self.rectPaintable (NullPaintable.getInstance))
    (setv self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable (ItemIndexPaintable.getInstance))
    (setv self.backgroundColor (int (. (BasicColorFactory.getInstance) TRANSPARENT_GREY)))
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (setv self.logged False)
    (setv self.fontHeight 0)
    None)
  (defn [staticmethod] createForm [#^ str title #^ (get list ABCustomItem) items #^ Rectangle rectangle #^ FormType formType #^ int border #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.form.ItemPaintableFactory [ItemPaintableFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv scrollSelectionForm (MultipleScrollSelectionHorizontalForm title items (ItemPaintableFactory.getInstance) border backgroundBasicColor foregroundBasicColor))
    (scrollSelectionForm.init rectangle formType)
    (return scrollSelectionForm))
  (defn __init__ [self #^ str title #^ (get list ABCustomItem) items #^ ItemPaintableFactory formPaintableFactory #^ int border #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.form.MultipleScrollSelectionFormRectPaintable [MultipleScrollSelectionFormRectPaintable])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (super) (__init__ title items formPaintableFactory border 3 backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (if (or (java_predicate J2MEUtil "isJ2ME") (java_predicate J2MEUtil "isHTML"))
      None
      (setv self.rectPaintable (MultipleScrollSelectionFormRectPaintable self)))
    None)
  (defn fillRect [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (graphics.setColor self.backgroundColor)
    (graphics.fillRect self.x self.y (self.rectangle.getWidth) (self.rectangle.getHeight))
    None)
  (defn init [self #^ Rectangle rectangle #^ FormType formType]
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.graphics.form.MultipleScrollSelectionFormVerticalPaintable [MultipleScrollSelectionFormVerticalPaintable])
    (import org.allbinary.graphics.form.MultipleScrollSelectionFormHorizontalPaintable [MultipleScrollSelectionFormHorizontalPaintable])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (java_super_call (super) "init" rectangle formType)
    (setv formTypeFactory (FormTypeFactory.getInstance))
    (cond
      (is formType formTypeFactory.HORIZONTAL_FORM)
        (setv self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable (MultipleScrollSelectionFormHorizontalPaintable self))
      (is formType formTypeFactory.VERTICAL_CENTER_FORM)
        (setv self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable (MultipleScrollSelectionFormVerticalPaintable self))
      (is formType formTypeFactory.NULL_FORM_TYPE)
        None
      True
        (raise (Exception formTypeFactory.UNK)))
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Font [Font])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv font (graphics.getFont))
    (setv self.fontHeight (font.getHeight))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn paintHorizontal [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int dx #^ int dy]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv dx2 (+ (self.paintItem graphics index item dx dy) self.border))
    (self.paintable.paint graphics index dx dy)
    (setv dx dx2)
    (return dx))
  (defn paintVertical [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int dx #^ int dy]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (self.paintItem graphics index item dx dy)
    (self.paintable.paint graphics index dx dy)
    (return dx))
  (defn getStartIndex [self]
    (return (self.getSelectedIndex)))
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (try
      (self.myFontProcessor.process graphics)
      (setv start (self.getStartIndex))
      (setv size (self.size))
      (setv dx self.x)
      (setv dy self.y)
      (self.rectPaintable.paint graphics)
      (graphics.drawString (self.getTitle) self.x (if (and (<= (setx _jw (- self.y self.fontHeight)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) 0)
      (setv item None)
      (for [index (range start size)]
        (setv item (self.get index))
        (when (>= dx (self.rectangle.getMaxX))
          (if self.logged
            None
            (do
              (setv self.logged True)
              (PreLogUtil.put (str (. (StringMaker) (append "painting beyond maxx: ") (appendint (int (self.rectangle.getMaxX))))) self self.canvasStrings.PAINT))))
        (setv dx (self.multipleScrollSelectionHorizontalFormTypeItemIndexPaintable.paint graphics index item dx dy)))
      (except [e Exception]
        (PreLogUtil.put self.commonStrings.EXCEPTION self self.canvasStrings.PAINT)))
    None))

; from javax.microedition.lcdui.Font import Font
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.graphics.paint.NullPaintable import NullPaintable
; from org.allbinary.graphics.paint.Paintable import Paintable
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(import org.allbinary.graphics.form.ItemIndexPaintable [ItemIndexPaintable])

