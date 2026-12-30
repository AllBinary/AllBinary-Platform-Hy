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
; package org.allbinary.android.api30
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.api5.ActivityFractureUtilAPI5 [ActivityFractureUtilAPI5])
(defclass [java_inherited_overloads] ActivityFractureUtilAPI30 [ActivityFractureUtilAPI5]
  (setv #^ ActivityFractureUtilAPI30 instance30 None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return ActivityFractureUtilAPI30.instance30))
  (defn setFullScreen [self #^ Activity activity]
    (import android.app.Activity [Activity])
    (import android.view.Window [Window])
    (import androidx.core.view.WindowCompat [WindowCompat])
    (import androidx.core.view.WindowInsetsCompat [WindowInsetsCompat])
    (import androidx.core.view.WindowInsetsControllerCompat [WindowInsetsControllerCompat])
    (setv window (activity.getWindow))
    (setv windowInsetsController (WindowCompat.getInsetsController window (window.getDecorView)))
    (windowInsetsController.hide (WindowInsetsCompat.Type.systemBars))
    (windowInsetsController.setSystemBarsBehavior WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE)
    None))

; from android.app.Activity import Activity
; from android.view.Window import Window
; from androidx.core.view.WindowCompat import WindowCompat
; from androidx.core.view.WindowInsetsCompat import WindowInsetsCompat
; from androidx.core.view.WindowInsetsControllerCompat import WindowInsetsControllerCompat
(defn _ActivityFractureUtilAPI30_instance30 []
  (return (ActivityFractureUtilAPI30)))

(lazy_static ActivityFractureUtilAPI30 "instance30" _ActivityFractureUtilAPI30_instance30)

