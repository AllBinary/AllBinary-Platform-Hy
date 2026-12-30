; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ABCustomItem []
  (setv #^ object NULL_CUSTOM_ITEM None)
  (defn [staticmethod] getNullInstance []
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (is ABCustomItem.NULL_CUSTOM_ITEM (. (NullUtil.getInstance) NULL_OBJECT))
      (setv ABCustomItem.NULL_CUSTOM_ITEM (ABCustomItem (. (StringUtil.getInstance) EMPTY_STRING) (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE))))
    (return ABCustomItem.NULL_CUSTOM_ITEM))
  (defn __init__ [self #^ str label #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn setOwner [self #^ Screen owner]
    (import javax.microedition.lcdui.Screen [Screen])
    None)
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn paintUnselected [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None)
  (defn isFocusable [self]
    (return False))
  (defn getLabel [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn setLabel [self #^ str label]
    None)
  (defn getHeight [self]
    (return 0))
  (defn setHeight [self #^ int height]
    None)
  (defn getValue [self]
    (return 0.0))
  (defn setValue [self #^ float value]
    None)
  (defn getMinimumWidth [self]
    (return 0))
  (defn getMinimumHeight [self]
    (return 0))
  (defn preMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from javax.microedition.lcdui.Screen import Screen
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _ABCustomItem_NULL_CUSTOM_ITEM []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static ABCustomItem "NULL_CUSTOM_ITEM" _ABCustomItem_NULL_CUSTOM_ITEM)

