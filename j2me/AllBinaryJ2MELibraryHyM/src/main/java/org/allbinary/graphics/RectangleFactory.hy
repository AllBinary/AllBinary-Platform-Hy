;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
; 
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
; 
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
; 
; Created By: Travis Berthelot
;  
; Generated Code Do Not Modify
; package org.allbinary.graphics
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass RectangleFactory []
  (setv #^ Rectangle SINGLETON None)
  (setv #^ (get list (get list Rectangle)) ARRAY_OF_ARRAYS (lfor _ (range 0) (* [None] 0))))

(defn _RectangleFactory_SINGLETON []
  (import org.allbinary.graphics.Rectangle [Rectangle])
  (import org.allbinary.graphics.PointFactory [PointFactory])
  (return (Rectangle (. (PointFactory.getInstance) ZERO_ZERO) 0 0)))

(lazy_static RectangleFactory "SINGLETON" _RectangleFactory_SINGLETON)

