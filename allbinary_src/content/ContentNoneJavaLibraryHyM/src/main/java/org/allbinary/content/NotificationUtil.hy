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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass NotificationUtil []
  (setv #^ NotificationUtil SINGLETON None)
  (defn [staticmethod] getInstance []
    (return NotificationUtil.SINGLETON))
  (defn notify [self command resource message]
    (import javax.microedition.lcdui.Command [Command])
    None))

; from javax.microedition.lcdui.Command import Command
(defn _NotificationUtil_SINGLETON []
  (return (NotificationUtil)))

(lazy_static NotificationUtil "SINGLETON" _NotificationUtil_SINGLETON)

