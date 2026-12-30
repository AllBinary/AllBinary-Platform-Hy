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
; package org.allbinary.android.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass VirtualKeyboardFactory []
  (setv #^ VirtualKeyboard virtualKeyboard None)
  (defn [staticmethod] init [#^ Activity activity]
    (import org.allbinary.android.AndroidInfoFactory [AndroidInfoFactory])
    (import org.allbinary.android.input.api1.VirtualKeyboardAPI1 [VirtualKeyboardAPI1])
    (import org.allbinary.android.input.api3.VirtualKeyboardAPI3 [VirtualKeyboardAPI3])
    (import android.app.Activity [Activity])
    (setv SDK_VERSION (. (AndroidInfoFactory.getInstance) (getVersion)))
    (if (<= SDK_VERSION 2)
      (setv VirtualKeyboardFactory.virtualKeyboard (VirtualKeyboardAPI1 activity))
      (setv VirtualKeyboardFactory.virtualKeyboard (VirtualKeyboardAPI3 activity)))
    None)
  (defn [staticmethod] getInstance []
    (return VirtualKeyboardFactory.virtualKeyboard)))

; from org.allbinary.android.AndroidInfoFactory import AndroidInfoFactory
; from org.allbinary.android.input.api1.VirtualKeyboardAPI1 import VirtualKeyboardAPI1
; from org.allbinary.android.input.api3.VirtualKeyboardAPI3 import VirtualKeyboardAPI3
; from android.app.Activity import Activity
(defn _VirtualKeyboardFactory_virtualKeyboard []
  (import org.allbinary.android.input.VirtualKeyboard [VirtualKeyboard])
  (return VirtualKeyboard.NULL_VIRTUAL_KEYBOARD))

(lazy_static VirtualKeyboardFactory "virtualKeyboard" _VirtualKeyboardFactory_virtualKeyboard)

