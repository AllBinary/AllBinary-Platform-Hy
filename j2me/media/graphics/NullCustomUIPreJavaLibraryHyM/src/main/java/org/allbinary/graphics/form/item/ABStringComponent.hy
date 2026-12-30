; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ABStringComponent []
  (setv #^ ABStringComponent NULL_STRING_COMPONENT None)
  (defn getBackgroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (return (. (BasicColorFactory.getInstance) WHITE)))
  (defn __init__ [self #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None)
  (defn getForegroundBasicColor [self]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (return (. (BasicColorFactory.getInstance) WHITE)))
  (defn setForegroundBasicColor [self #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    None))

; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
(defn _ABStringComponent_NULL_STRING_COMPONENT []
  (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
  (return (ABStringComponent (. (BasicColorFactory.getInstance) BLACK) (. (BasicColorFactory.getInstance) WHITE))))

(lazy_static ABStringComponent "NULL_STRING_COMPONENT" _ABStringComponent_NULL_STRING_COMPONENT)

