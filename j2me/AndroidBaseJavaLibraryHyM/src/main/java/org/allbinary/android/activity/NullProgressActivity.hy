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
; package org.allbinary.android.activity
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.android.activity.ProgressActivityInterface [ProgressActivityInterface])
(defclass NullProgressActivity [ProgressActivityInterface]
  (setv #^ NullProgressActivity NULL_PROGRESS_ACTIVITY None)
  (defn runOnUiThread [self action]
    None)
  (defn onDismissTitleProgressBar [self]
    None)
  (defn onShowTitleProgressBar [self value indeterminate]
    None)
  (defn onTitleProgressBarSetProgress [self value]
    None))

(defn _NullProgressActivity_NULL_PROGRESS_ACTIVITY []
  (return (NullProgressActivity)))

(lazy_static NullProgressActivity "NULL_PROGRESS_ACTIVITY" _NullProgressActivity_NULL_PROGRESS_ACTIVITY)

