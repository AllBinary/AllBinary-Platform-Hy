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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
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
  (defn __init__ [self poolName numThreads priority]
    (__class__._java_defaults self)
    (. (super) (__init__ poolName numThreads priority))
    (__class__._init_fields self)
    None)
  (defn runTask [self task]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_runTask_unlocked") (__get__ self __class__)) task)))
    None)
  (defn _runTask_unlocked [self task]
    (java_super_call (super) "runTask" task)
    None)
  (defn startTask [self task]
    None)
  (defn completedTask [self task]
    None))

; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
(defn _ImageThreadPool_instance []
  (import org.allbinary.thread.ThreadPool [ThreadPool])
  (return (ImageThreadPool "ImageLoader" 1 ThreadPool.NORMAL_PRIORITY)))

(lazy_static ImageThreadPool "instance" _ImageThreadPool_instance)

