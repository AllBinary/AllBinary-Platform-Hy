; Generated Code Do Not Modify
; package org.allbinary.android
(import __future__ [annotations])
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
  (defn __init__ [self activity rootViewId]
    (import android.app.Activity [Activity])
    (__class__._init_fields self)
    (setv self.activity activity)
    (setv self.rootViewId rootViewId)
    None)
  (defn setMainViews [self viewArray]
    (setv self.mainViewArray viewArray)
    None)
  (defn setTopViewArray [self topViewArray]
    (setv self.topViewArray topViewArray)
    None)
  (defn setMainView [self id]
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

