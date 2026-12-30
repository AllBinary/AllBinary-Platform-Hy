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
; package org.allbinary.android.api1
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.ActivityFractureUtil [ActivityFractureUtil])
(defclass [java_inherited_overloads] ActivityFractureUtilAPI1 [ActivityFractureUtil]
  (setv #^ ActivityFractureUtilAPI1 instance None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return ActivityFractureUtilAPI1.instance))
  (defn process [self #^ Activity activity]
    (import android.app.Activity [Activity])
    None)
  (defn setFullScreen [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (import android.view.WindowManager [WindowManager])
    (. (activity.getWindow) (setFlags WindowManager.LayoutParams.FLAG_FULLSCREEN WindowManager.LayoutParams.FLAG_FULLSCREEN))
    None))

; from android.app.Activity import Activity
; from android.view.WindowManager import WindowManager
(defn _ActivityFractureUtilAPI1_instance []
  (return (ActivityFractureUtilAPI1)))

(lazy_static ActivityFractureUtilAPI1 "instance" _ActivityFractureUtilAPI1_instance)

