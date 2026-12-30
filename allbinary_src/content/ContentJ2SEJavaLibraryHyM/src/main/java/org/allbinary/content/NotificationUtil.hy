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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NotificationUtil []
  (setv #^ NotificationUtil SINGLETON None)
  (defn _init_fields [self]
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (setv self.notificationManager (. (ResourceUtil.getInstance) (getContext) (getSystemService Context.NOTIFICATION_SERVICE)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return NotificationUtil.SINGLETON))
  (defn notify [self #^ Command command #^ str resource #^ str message]
    (import org.allbinary.content.CommandUriAction [CommandUriAction])
    (import javax.microedition.lcdui.Command [Command])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.TsUtil [TsUtil])
    (setv context (. (ResourceUtil.getInstance) (getContext)))
    (setv intent (. (CommandUriAction.getInstance) (getIntent command)))
    (setv integer (. (ResourceUtil.getInstance) (getResourceId resource)))
    (setv notification (Notification (int integer) message (int (* (time.time) 1000))))
    (setv pendingIntent (PendingIntent.getActivity context 0 intent 0))
    (notification.setLatestEventInfo context (command.getLabel) message pendingIntent)
    (self.notificationManager.notify (. (TsUtil.getInstance) (hashCode command)) notification)
    None))

; from javax.microedition.lcdui.Command import Command
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.TsUtil import TsUtil
(defn _NotificationUtil_SINGLETON []
  (return (NotificationUtil)))

(lazy_static NotificationUtil "SINGLETON" _NotificationUtil_SINGLETON)

