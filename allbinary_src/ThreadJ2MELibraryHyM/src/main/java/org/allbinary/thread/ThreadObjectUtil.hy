; Generated Code Do Not Modify
; package org.allbinary.thread
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ThreadObjectUtil []
  (setv #^ ThreadObjectUtil instance None)
  (defn _init_fields [self]
    (setv self.NULL_PRIORITY_RUNNABLE (NullPriorityRunnable))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ThreadObjectUtil.instance))
  (defn notifyObject [self #^ object anyType]
    (. (java_monitor anyType) (notify))
    None)
  (defn waitObject [self #^ object anyType]
    (java_wait anyType)
    None)
  (defn waitObjectFor [self #^ object anyType #^ long delay]
    (import org.allbinary.TsUtil [TsUtil])
    (. (TsUtil.getInstance) (waitFor anyType delay))
    None)
  (defn processThread [self #^ object runnable]
    (setv thread (JavaThread :target runnable.run))
    (thread.start)
    None))

; from org.allbinary.TsUtil import TsUtil
(import org.allbinary.thread.NullPriorityRunnable [NullPriorityRunnable])
(defn _ThreadObjectUtil_instance []
  (return (ThreadObjectUtil)))

(lazy_static ThreadObjectUtil "instance" _ThreadObjectUtil_instance)

