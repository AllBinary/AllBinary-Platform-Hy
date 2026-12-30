; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.android.view
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.android.view.BaseViewWrapper [BaseViewWrapper])
(defclass [java_inherited_overloads] ViewWrapper [BaseViewWrapper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "view" None))
    None)
  (defn _init_fields [self]
    (when (not-in "view" (vars self))
      (setv self.view None))
    None)
  (defn __init__ [self #^ View view]
    (__class__._java_defaults self)
    (import android.view.View [View])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.view view)
    None)
  (defn invalidate [self]
    (self.view.invalidate)
    None)
  (defn postInvalidate [self]
    (self.view.postInvalidate)
    None))

; from android.view.View import View

