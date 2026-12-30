; Generated Code Do Not Modify
; package org.allbinary.android
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import android.view.View [View])
(defclass ViewSwapper []
  (setv #^ (get list View) NULL_VIEW_ARRAY (* [None] 0))
  (defn _init_fields [self]
    (when (not-in "rootViewId" (vars self))
      (setv self.rootViewId 0))
    (when (not-in "activity" (vars self))
      (setv self.activity None))
    (setv self.currentMainViewId (- 1))
    (setv self.mainViewArray ViewSwapper.NULL_VIEW_ARRAY)
    (setv self.topViewArray ViewSwapper.NULL_VIEW_ARRAY)
    None)
  (defn __init__ [self #^ Activity activity #^ int rootViewId]
    (import android.app.Activity [Activity])
    (__class__._init_fields self)
    (setv self.activity activity)
    (setv self.rootViewId rootViewId)
    None)
  (defn setMainViews [self #^ (get list View) viewArray]
    (setv self.mainViewArray viewArray)
    None)
  (defn setTopViewArray [self #^ (get list View) topViewArray]
    (setv self.topViewArray topViewArray)
    None)
  (defn setMainView [self #^ int id]
    (import android.view.ViewGroup [ViewGroup])
    (setv viewGroup (self.activity.findViewById self.rootViewId))
    (when (!= id self.currentMainViewId)
      (for [index (range 0 (len self.topViewArray))]
        (viewGroup.removeView (get self.topViewArray index)))
      (for [index (range 0 (len self.mainViewArray))]
        (when (!= id (. (get self.mainViewArray index) (getId)))
          (viewGroup.removeView (get self.mainViewArray index))))
      (for [index (range 0 (len self.mainViewArray))]
        (when (= id (. (get self.mainViewArray index) (getId)))
          (viewGroup.addView (get self.mainViewArray index))
          (setv self.currentMainViewId id)))
      (for [index (range 0 (len self.topViewArray))]
        (viewGroup.addView (get self.topViewArray index))))
    None))

; from android.app.Activity import Activity
; from android.view.ViewGroup import ViewGroup

