; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
(import time)
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.thread.ThreadPool [ThreadPool])
(defclass [java_inherited_overloads] MusicThreadPool [ThreadPool]
  (setv #^ ThreadPool THREAD_POOL None)
  (defn [staticmethod] getInstance []
    (return MusicThreadPool.THREAD_POOL))
  (defn __init__ [self poolName numThreads priority]
    (. (super) (__init__ poolName numThreads priority))
    None)
  (defn runTask [self task]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append (. (StringUtil.getInstance) (toString task))) (appendlong (int (int (* (time.time) 1000)))))) self self.threadPoolStrings.ADD_TASK)
    (java_super_call (super) "runTask" task)
    None)
  (defn startTask [self task]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append self.threadPoolStrings.START_TASK) (append (. (StringUtil.getInstance) (toString task))) (appendlong (int (int (* (time.time) 1000)))))) self self.commonStrings.RUN)
    None)
  (defn completedTask [self task]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append self.threadPoolStrings.COMPLETE_TASK) (append (. (StringUtil.getInstance) (toString task))) (appendlong (int (int (* (time.time) 1000)))))) self self.commonStrings.RUN)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _MusicThreadPool_THREAD_POOL []
  (import org.allbinary.thread.ThreadPool [ThreadPool])
  (import org.allbinary.thread.ThreadPool [ThreadPool])
  (return (ThreadPool "Music" 2 ThreadPool.NORMAL_PRIORITY)))

(lazy_static MusicThreadPool "THREAD_POOL" _MusicThreadPool_THREAD_POOL)

