; Generated Code Do Not Modify
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.form.ABCustomForm [ABCustomForm])
(defclass [java_inherited_overloads] PaintableForm [ABCustomForm]
  (setv #^ object NULL_PAINTABLE_FORM None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "canvasStrings" None))
    (. (vars self) (setdefault "rectangle" None))
    (. (vars self) (setdefault "x" 0))
    (. (vars self) (setdefault "y" 0))
    (. (vars self) (setdefault "formType" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.RectangleFactory [RectangleFactory])
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (setv self.canvasStrings (CanvasStrings.getInstance))
    (setv self.rectangle RectangleFactory.SINGLETON)
    (when (not-in "x" (vars self))
      (setv self.x 0))
    (when (not-in "y" (vars self))
      (setv self.y 0))
    (setv self.formType (. (FormTypeFactory.getInstance) NULL_FORM_TYPE))
    None)
  (defn [staticmethod] getNullPaintableForm []
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (is PaintableForm.NULL_PAINTABLE_FORM (. (NullUtil.getInstance) NULL_OBJECT))
      (setv PaintableForm.NULL_PAINTABLE_FORM (PaintableForm (. (StringUtil.getInstance) EMPTY_STRING) (* [None] 0) (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE))))
    (return PaintableForm.NULL_PAINTABLE_FORM))
  (defn __init__ [self #^ str title #^ (get list ABCustomItem) items #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (super) (__init__ title items backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (self.setSelectedIndex 0)
    None)
  (defn init [self #^ Rectangle rectangle #^ FormType formType]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (setv self.rectangle rectangle)
    (setv point (self.rectangle.getPoint))
    (setv self.x (point.getX))
    (setv self.y (point.getY))
    (setv self.formType formType)
    None)
  (defn getWidth [self]
    (return (self.rectangle.getWidth))))

; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.RectangleFactory import RectangleFactory
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
(import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
(defn _PaintableForm_NULL_PAINTABLE_FORM []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static PaintableForm "NULL_PAINTABLE_FORM" _PaintableForm_NULL_PAINTABLE_FORM)

