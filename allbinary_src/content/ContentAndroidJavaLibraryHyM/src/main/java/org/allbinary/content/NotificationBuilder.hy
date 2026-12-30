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
; package org.allbinary.content
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NotificationBuilder []
  (setv #^ NotificationBuilder NULL_NOTIFICATION_BUILDER None)
  (defn build [self #^ Context context #^ Command command #^ str message #^ int integer #^ PendingIntent pendingIntent]
    (import org.allbinary.android.NullParcelable [NullParcelable])
    (import javax.microedition.lcdui.Command [Command])
    (import android.app.PendingIntent [PendingIntent])
    (import android.content.Context [Context])
    (import android.os.Parcelable [Parcelable])
    (return NullParcelable.NULL_PARCELABLE)))

; from org.allbinary.android.NullParcelable import NullParcelable
; from javax.microedition.lcdui.Command import Command
; from android.app.PendingIntent import PendingIntent
; from android.content.Context import Context
; from android.os.Parcelable import Parcelable
(defn _NotificationBuilder_NULL_NOTIFICATION_BUILDER []
  (return (NotificationBuilder)))

(lazy_static NotificationBuilder "NULL_NOTIFICATION_BUILDER" _NotificationBuilder_NULL_NOTIFICATION_BUILDER)

