; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.form.item.CustomCustomItem [CustomCustomItem])
(import org.allbinary.graphics.form.item.ABCustomItemInterface [ABCustomItemInterface])
(defclass [java_inherited_overloads] ABTextItem [#* (java_bases CustomCustomItem ABCustomItemInterface)]
  (defn __init__ [self #^ str label #^ int layout #^ str altText #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ label backgroundBasicColor foregroundBasicColor))
    None)
  (defn keyPressed [self #^ int keyCode]
    None)
  (defn paintUnselected [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn getLabelStringComponent [self]
    (import org.allbinary.graphics.form.item.ABStringComponent [ABStringComponent])
    (return ABStringComponent.NULL_STRING_COMPONENT))
  (defn getMinimumWidth [self]
    (return (java_super_call (super) "getMinimumWidth")))
  (defn getMinimumHeight [self]
    (return (java_super_call (super) "getMinimumHeight")))
  (defn getLabel [self]
    (return (java_super_call (super) "getLabel")))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (java_super_call (super) "paintXY" graphics x y)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.graphics.color.BasicColor import BasicColor

