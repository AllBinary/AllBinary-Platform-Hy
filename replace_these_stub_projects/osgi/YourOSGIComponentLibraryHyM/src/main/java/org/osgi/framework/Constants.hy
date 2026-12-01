; Generated Code Do Not Modify
; package org.osgi.framework
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
; Java interface
(defclass Constants []
  (setv #^ str BUNDLE_SYMBOLICNAME None))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _Constants_BUNDLE_SYMBOLICNAME []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (. (StringUtil.getInstance) EMPTY_STRING)))

(lazy_static Constants "BUNDLE_SYMBOLICNAME" _Constants_BUNDLE_SYMBOLICNAME)

