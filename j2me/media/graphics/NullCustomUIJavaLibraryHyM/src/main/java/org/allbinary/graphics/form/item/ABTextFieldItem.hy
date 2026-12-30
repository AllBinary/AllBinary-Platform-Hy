; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.form.item.ABTextItem [ABTextItem])
(defclass [java_inherited_overloads] ABTextFieldItem [ABTextItem]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "font" None))
    None)
  (defn _init_fields [self]
    (when (not-in "font" (vars self))
      (setv self.font None))
    None)
  (defn __init__ [self #^ Canvas canvas #^ Visitor visitor #^ str label #^ str value #^ int maxSize #^ int layout #^ str altText #^ Font font #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import javax.microedition.lcdui.Canvas [Canvas])
    (import javax.microedition.lcdui.Font [Font])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (. (super) (__init__ label layout altText backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (setv self.font font)
    None)
  (defn getLabel [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn setLabel [self #^ str label]
    None)
  (defn getString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn setString [self #^ str string]
    None)
  (defn setFocus [self #^ bool state]
    None)
  (defn getFontHeight [self]
    (return (self.font.getHeight)))
  (defn setBackgroundBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn setForegroundBasicColorP [self #^ BasicColor basicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None))

; from javax.microedition.lcdui.Canvas import Canvas
; from javax.microedition.lcdui.Font import Font
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.visitor.Visitor import Visitor

