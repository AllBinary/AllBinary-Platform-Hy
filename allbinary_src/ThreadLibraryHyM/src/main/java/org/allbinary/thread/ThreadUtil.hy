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
; package org.allbinary.thread
(import __future__ [annotations])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ThreadUtil []
  (setv #^ ThreadUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.JOIN "join")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ThreadUtil.instance))
  (defn isRunning [self #^ JavaThread thread]
    (if (and (is-not thread None) (thread.is_alive))
      (return True)
      (return False))
    None)
  (defn join [self #^ JavaThread thread]
    (when (. (ThreadUtil.getInstance) (isRunning thread))
      (self.logUtil.putF "Waiting for Thread To Join/End" self self.JOIN)
      (thread.join))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _ThreadUtil_instance []
  (return (ThreadUtil)))

(lazy_static ThreadUtil "instance" _ThreadUtil_instance)

