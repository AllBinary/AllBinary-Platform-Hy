; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(defclass [java_inherited_overloads] PooledThread [JavaThread]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "threadObjectUtil" None))
    (. (vars self) (setdefault "threadPool" None))
    (. (vars self) (setdefault "INTERRUPT_EXCEPTION" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.threadObjectUtil (ThreadObjectUtil.getInstance))
    (when (not-in "threadPool" (vars self))
      (setv self.threadPool None))
    (setv self.INTERRUPT_EXCEPTION "Exit InterruptedException")
    None)
  (defn __init__ [self #^ ThreadPool threadPool]
    (__class__._java_defaults self)
    (. (super) (__init__ :name (threadPool.createName)))
    (__class__._init_fields self)
    (self.logUtil.putF self.commonStrings.CONSTRUCTOR self self.commonStrings.CONSTRUCTOR)
    (setv self.threadPool threadPool)
    None)
  (defn run [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.threadPool.threadStarted)
    (while True
      (setv task2 self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
      (try
        (setv task2 (self.threadPool.getTask))
        (when (is task2 self.threadPool.NULL_RUNNABLE)
          (return))
        (setv self.threadPool.runningTask True)
        (self.threadPool.startTask task2)
        (except [ex InterruptedError]
          (setv logUtil (LogUtil.getInstance))
          (logUtil.putF self.INTERRUPT_EXCEPTION self self.commonStrings.RUN)
          (break)))
      (when (is task2 self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
        (break))
      (try
        (task2.run)
        (self.threadPool.completedTask task2)
        (setv self.threadPool.runningTask False)
        (except [e Exception]
          (setv logUtil (LogUtil.getInstance))
          (logUtil.put (str (. (StringMaker) (append self.commonStrings.EXCEPTION_LABEL) (append (. (StringUtil.getInstance) (toString task2))))) self self.commonStrings.RUN e))))
    (self.threadPool.threadStopped)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.thread.ThreadObjectUtil [ThreadObjectUtil])

