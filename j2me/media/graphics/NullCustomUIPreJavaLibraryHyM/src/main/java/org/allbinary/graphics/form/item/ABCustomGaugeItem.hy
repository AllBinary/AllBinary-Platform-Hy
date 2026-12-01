; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
(defclass [java_inherited_overloads] ABCustomGaugeItem [ABCustomItem]
  (setv #^ ABCustomGaugeItem NULL_GAUGE_ITEM None)
  (defn __init__ [self label maxValue initialValue backgroundBasicColor foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (. (super) (__init__ label backgroundBasicColor foregroundBasicColor))
    None))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _ABCustomGaugeItem_NULL_GAUGE_ITEM []
  (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (ABCustomGaugeItem (. (StringUtil.getInstance) EMPTY_STRING) 1 0 (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE))))

(lazy_static ABCustomGaugeItem "NULL_GAUGE_ITEM" _ABCustomGaugeItem_NULL_GAUGE_ITEM)

