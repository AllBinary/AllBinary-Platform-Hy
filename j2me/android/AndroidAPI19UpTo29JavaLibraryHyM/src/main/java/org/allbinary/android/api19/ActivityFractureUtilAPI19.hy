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
; package org.allbinary.android.api19
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.api5.ActivityFractureUtilAPI5 [ActivityFractureUtilAPI5])
(defclass [java_inherited_overloads] ActivityFractureUtilAPI19 [ActivityFractureUtilAPI5]
  (setv #^ ActivityFractureUtilAPI19 instance19 None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return ActivityFractureUtilAPI19.instance19))
  (defn setFullScreen [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (import android.view.View [View])
    (setv decorView (. (activity.getWindow) (getDecorView)))
    (setv visibility (| View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY View.SYSTEM_UI_FLAG_HIDE_NAVIGATION View.SYSTEM_UI_FLAG_FULLSCREEN))
    (decorView.setSystemUiVisibility visibility)
    None))

; from android.app.Activity import Activity
; from android.view.View import View
(defn _ActivityFractureUtilAPI19_instance19 []
  (return (ActivityFractureUtilAPI19)))

(lazy_static ActivityFractureUtilAPI19 "instance19" _ActivityFractureUtilAPI19_instance19)

