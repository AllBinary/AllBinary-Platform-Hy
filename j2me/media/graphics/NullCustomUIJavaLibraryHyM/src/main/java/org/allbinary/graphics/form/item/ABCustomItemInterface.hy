; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass ABCustomItemInterface []
  (defn getMinimumWidth [self]
    (raise (NotImplementedError)))
  (defn getMinimumHeight [self]
    (raise (NotImplementedError)))
  (defn getLabel [self]
    (raise (NotImplementedError)))
  (defn paintXY [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (NotImplementedError)))
  (defn paintUnselected [self #^ Graphics graphics #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (raise (NotImplementedError))))

; from javax.microedition.lcdui.Graphics import Graphics

