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
(import time)
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.content.NotificationBuilder [NotificationBuilder])
(defclass [java_inherited_overloads] NotificationBuilderAPI23 [NotificationBuilder]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn build [self context command message integer pendingIntent]
    (import javax.microedition.lcdui.Command [Command])
    (import android.app.Notification [Notification])
    (import android.app.Notification.Builder [Builder])
    (import android.app.PendingIntent [PendingIntent])
    (import android.content.Context [Context])
    (import android.os.Parcelable [Parcelable])
    (setv notification (. (Builder context) (setSmallIcon (int integer)) (setTicker message) (setWhen (int (* (time.time) 1000))) (setContentTitle (command.getLabel)) (setContentText message) (setContentIntent pendingIntent) (build)))
    (return notification)))

; from javax.microedition.lcdui.Command import Command
; from android.app.Notification import Notification
; from android.app.Notification.Builder import Builder
; from android.app.PendingIntent import PendingIntent
; from android.content.Context import Context
; from android.os.Parcelable import Parcelable

