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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NotificationUtil []
  (setv #^ NotificationUtil SINGLETON None)
  (defn _init_fields [self]
    (import android.app.NotificationManager [NotificationManager])
    (import android.content.Context [Context])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.notificationManager (. (ResourceUtil.getInstance) (getContext) (getSystemService Context.NOTIFICATION_SERVICE)))
    (when (not-in "notificationBuilder" (vars self))
      (setv self.notificationBuilder None))
    None)
  (defn [staticmethod] getInstance []
    (return NotificationUtil.SINGLETON))
  (defn __init__ [self]
    (import org.allbinary.content.NotificationBuilder [NotificationBuilder])
    (import org.allbinary.content.NotificationBuilderAPI23 [NotificationBuilderAPI23])
    (import org.allbinary.android.AndroidInfoFactory [AndroidInfoFactory])
    (__class__._init_fields self)
    (setv SDK_VERSION (. (AndroidInfoFactory.getInstance) (getVersion)))
    (if (> SDK_VERSION 22)
      (setv self.notificationBuilder (NotificationBuilderAPI23))
      (setv self.notificationBuilder NotificationBuilder.NULL_NOTIFICATION_BUILDER))
    None)
  (defn notify [self #^ Command command #^ str resource #^ str message]
    (import org.allbinary.content.CommandUriAction [CommandUriAction])
    (import javax.microedition.lcdui.Command [Command])
    (import android.app.PendingIntent [PendingIntent])
    (import android.content.Context [Context])
    (import android.content.Intent [Intent])
    (import org.allbinary.android.AndroidInfoFactory [AndroidInfoFactory])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv context (. (ResourceUtil.getInstance) (getContext)))
    (setv intent (. (CommandUriAction.getInstance) (getIntent command)))
    (setv integer (. (ResourceUtil.getInstance) (getResourceId resource)))
    (setv FLAG_IMMUTABLE (- (% (+ (<< 1 (& 26 31)) 0x80000000) 0x100000000) 0x80000000))
    (setv SDK_VERSION (. (AndroidInfoFactory.getInstance) (getVersion)))
    (setv pendingIntent (PendingIntent.getActivity context 0 intent (if (> SDK_VERSION 22) FLAG_IMMUTABLE 0)))
    (when (is self.notificationBuilder None)
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.EXCEPTION self commonStrings.NOT_IMPLEMENTED)
      (return))
    (self.notificationBuilder.build context command message integer pendingIntent)
    None))

; from javax.microedition.lcdui.Command import Command
; from android.app.Notification import Notification
; from android.app.NotificationManager import NotificationManager
; from android.app.PendingIntent import PendingIntent
; from android.content.Context import Context
; from android.content.Intent import Intent
; from org.allbinary.android.AndroidInfoFactory import AndroidInfoFactory
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _NotificationUtil_SINGLETON []
  (return (NotificationUtil)))

(lazy_static NotificationUtil "SINGLETON" _NotificationUtil_SINGLETON)

