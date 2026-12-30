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
  (defn [staticmethod] getInstance []
    (return NotificationUtil.SINGLETON))
  (defn notify [self #^ Command command #^ str resource #^ str message]
    (import javax.microedition.lcdui.Command [Command])
    None))

; from javax.microedition.lcdui.Command import Command
(defn _NotificationUtil_SINGLETON []
  (return (NotificationUtil)))

(lazy_static NotificationUtil "SINGLETON" _NotificationUtil_SINGLETON)

