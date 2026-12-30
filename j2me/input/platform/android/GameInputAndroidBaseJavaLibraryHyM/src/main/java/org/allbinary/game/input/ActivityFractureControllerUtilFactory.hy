; Generated Code Do Not Modify
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ActivityFractureControllerUtilFactory []
  (defn [staticmethod] getInstance []
    (import org.allbinary.game.input.AndroidAPI12KeyFactory [AndroidAPI12KeyFactory])
    (import org.allbinary.game.input.AndroidAPI9KeyFactory [AndroidAPI9KeyFactory])
    (import org.allbinary.game.input.AndroidAPI1KeyFactory [AndroidAPI1KeyFactory])
    (import org.allbinary.android.AndroidInfoFactory [AndroidInfoFactory])
    (setv SDK_VERSION (. (AndroidInfoFactory.getInstance) (getVersion)))
    (cond
      (<= SDK_VERSION 8)
        (return (AndroidAPI1KeyFactory.getInstance))
      (<= SDK_VERSION 11)
        (return (AndroidAPI9KeyFactory.getInstance))
      True
        (return (AndroidAPI12KeyFactory.getAPI12Instance)))
    None))

; from org.allbinary.android.AndroidInfoFactory import AndroidInfoFactory

