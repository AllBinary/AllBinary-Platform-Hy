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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseUtil []
  (setv #^ LicenseUtil instance None)
  (setv _lock (threading.RLock))
  (defn [staticmethod] getInstance []
    (return LicenseUtil.instance))
  (defn init [self]
    None)
  (defn isRunning [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_isRunning_unlocked") (__get__ self __class__)))))
    None)
  (defn _isRunning_unlocked [self]
    (return False))
  (defn setRunning [self running]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setRunning_unlocked") (__get__ self __class__)) running)))
    None)
  (defn _setRunning_unlocked [self running]
    None)
  (defn shouldWait [self commandListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (return (java_predicate self "isRunning"))))

; from javax.microedition.lcdui.CommandListener import CommandListener
(defn _LicenseUtil_instance []
  (return (LicenseUtil)))

(lazy_static LicenseUtil "instance" _LicenseUtil_instance)

