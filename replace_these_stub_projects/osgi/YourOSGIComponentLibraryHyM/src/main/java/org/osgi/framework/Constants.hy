; Generated Code Do Not Modify
; package org.osgi.framework
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
; Java interface
(defclass Constants []
  (setv #^ str BUNDLE_SYMBOLICNAME None))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _Constants_BUNDLE_SYMBOLICNAME []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (. (StringUtil.getInstance) EMPTY_STRING)))

(lazy_static Constants "BUNDLE_SYMBOLICNAME" _Constants_BUNDLE_SYMBOLICNAME)

