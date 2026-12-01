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
; package org.allbinary.android.api16
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.api5.ActivityFractureUtilAPI5 [ActivityFractureUtilAPI5])
(defclass [java_inherited_overloads] ActivityFractureUtilAPI16 [ActivityFractureUtilAPI5]
  (setv #^ ActivityFractureUtilAPI16 instance16 None)
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn [staticmethod] getInstance []
    (return ActivityFractureUtilAPI16.instance16))
  (defn setFullScreen [self activity]
    (import android.app.Activity [Activity])
    (import android.view.View [View])
    (setv decorView (. (activity.getWindow) (getDecorView)))
    (setv visibility (| View.SYSTEM_UI_FLAG_HIDE_NAVIGATION View.SYSTEM_UI_FLAG_FULLSCREEN))
    (decorView.setSystemUiVisibility visibility)
    None))

; from android.app.Activity import Activity
; from android.view.View import View
(defn _ActivityFractureUtilAPI16_instance16 []
  (return (ActivityFractureUtilAPI16)))

(lazy_static ActivityFractureUtilAPI16 "instance16" _ActivityFractureUtilAPI16_instance16)

