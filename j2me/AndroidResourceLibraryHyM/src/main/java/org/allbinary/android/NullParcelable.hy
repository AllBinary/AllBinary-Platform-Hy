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
; package org.allbinary.android
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import android.os.Parcelable [Parcelable])
(defclass NullParcelable [Parcelable]
  (setv #^ NullParcelable NULL_PARCELABLE None)
  (defn describeContents [self]
    (raise (RuntimeError)))
  (defn writeToParcel [self dest flags]
    (import android.os.Parcel [Parcel])
    None))

; from android.os.Parcel import Parcel
(defn _NullParcelable_NULL_PARCELABLE []
  (return (NullParcelable)))

(lazy_static NullParcelable "NULL_PARCELABLE" _NullParcelable_NULL_PARCELABLE)

