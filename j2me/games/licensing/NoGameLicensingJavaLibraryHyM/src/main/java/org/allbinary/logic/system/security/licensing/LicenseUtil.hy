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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LicenseUtil []
  (setv #^ LicenseUtil instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return LicenseUtil.instance))
  (defn init [self]
    None)
  (defn isRunning [self]
    (with [(java_monitor self.lockObject)]
      (return False))
    None)
  (defn setRunning [self #^ bool running]
    (with [(java_monitor self.lockObject)]
      None)
    None)
  (defn shouldWait [self #^ CommandListener commandListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (return (java_predicate self "isRunning"))))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.thread.SynchObject import SynchObject
(defn _LicenseUtil_instance []
  (return (LicenseUtil)))

(lazy_static LicenseUtil "instance" _LicenseUtil_instance)

