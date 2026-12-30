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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.thread.ThreadPool [ThreadPool])
;This is mainly for network communications.
(defclass [java_inherited_overloads] ImageThreadPool [ThreadPool]
  (setv #^ ThreadPool instance None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return ImageThreadPool.instance))
  (defn __init__ [self #^ str poolName #^ int numThreads #^ int priority]
    (__class__._java_defaults self)
    (. (super) (__init__ poolName numThreads priority))
    (__class__._init_fields self)
    None)
  (defn runTask [self #^ object task]
    (with [(java_monitor self.lockObject)]
      (java_super_call (super) "runTask" task))
    None)
  (defn startTask [self #^ object task]
    None)
  (defn completedTask [self #^ object task]
    None))

; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _ImageThreadPool_instance []
  (import org.allbinary.thread.ThreadPool [ThreadPool])
  (return (ImageThreadPool "ImageLoader" 1 ThreadPool.NORMAL_PRIORITY)))

(lazy_static ImageThreadPool "instance" _ImageThreadPool_instance)

