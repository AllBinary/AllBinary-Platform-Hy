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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AndroidUtil []
  (setv #^ Activity NULL_ACTIVITY None)
  (setv #^ int version None)
  (defn [staticmethod] isMemoryRestrictive []
    (when (< AndroidUtil.version 30)
      (return True))
    (return False))
  (defn [staticmethod] isAndroid []
    (return True)))

; from android.app.Activity import Activity
; from android.os.Build import Build
(defn _AndroidUtil_NULL_ACTIVITY []
  (import android.app.Activity [Activity])
  (return (Activity)))

(lazy_static AndroidUtil "NULL_ACTIVITY" _AndroidUtil_NULL_ACTIVITY)
(defn _AndroidUtil_version []
  (import android.os.Build [Build])
  (return (int Build.VERSION.SDK)))

(lazy_static AndroidUtil "version" _AndroidUtil_version)

