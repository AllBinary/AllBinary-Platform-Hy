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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ThreadPool []
  (setv #^ str ROOT_NAME "-PooledThread-")
  (setv #^ int NORMAL_PRIORITY None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.lockObject (object))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.NULL_RUNNABLE (NullRunnable.getInstance))
    (setv self.threadPoolStrings (ThreadPoolStrings.getInstance))
    (setv self.threadObjectUtil (ThreadObjectUtil.getInstance))
    (when (not-in "poolName" (vars self))
      (setv self.poolName None))
    (when (not-in "priority" (vars self))
      (setv self.priority 0))
    (setv self.isAlive False)
    (setv self.taskQueue (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (when (not-in "threadID" (vars self))
      (setv self.threadID 0))
    (when (not-in "numThreads" (vars self))
      (setv self.numThreads 0))
    (when (not-in "runningTask" (vars self))
      (setv self.runningTask False))
    None)
  (defn __init__ [self #^ str poolName #^ int numThreads #^ int priority]
    (__class__._init_fields self)
    (setv self.poolName poolName)
    (setv self.priority priority)
    (setv self.numThreads numThreads)
    None)
  (defn init [self]
    (import org.allbinary.thread.PooledThread [PooledThread])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (when (not self.isAlive)
      (setv self.isAlive True)
      (setv self.taskQueue (BasicArrayListD))
      (setv pooledThread None)
      (for [i (range 0 self.numThreads)]
        (setv pooledThread (PooledThread self))
        (pooledThread.setPriority self.priority)
        (pooledThread.start)))
    None)
  (defn runAPriorityTask [self]
    (raise (RuntimeError)))
  (defn runTaskWithPriority [self #^ PriorityRunnable task]
    (with [(java_monitor self.lockObject)]
      (when (not self.isAlive)
        (self.init))
      (when (is-not task None)
        (setv size (self.taskQueue.size))
        (setv runnable None)
        (setv lowerPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
        (for [index (range 0 size)]
          (setv runnable (self.taskQueue.get index))
          (when (> (runnable.getPriority) (task.getPriority))
            (setv lowerPriorityRunnable runnable)
            (break)))
        (if (is lowerPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
          (self.taskQueue.add task)
          (do
            (setv index (self.taskQueue.indexOf lowerPriorityRunnable))
            (self.taskQueue.addAt index task)))
        (. (java_monitor self.lockObject) (notify))))
    None)
  (defn runTask [self #^ object task]
    (with [(java_monitor self.lockObject)]
      (when (not self.isAlive)
        (self.init))
      (when (is-not task None)
        (self.taskQueue.add task)
        (. (java_monitor self.lockObject) (notify))))
    None)
  (defn getTask [self]
    (with [(java_monitor self.lockObject)]
      (while (= (self.taskQueue.size) 0)
        (when (not self.isAlive)
          (return self.NULL_RUNNABLE))
        (java_wait self.lockObject))
      (setv runnable (self.taskQueue.removeAt 0))
      (return runnable))
    None)
  (defn clear [self]
    (with [(java_monitor self.lockObject)]
      (when self.isAlive
        (self.taskQueue.clear)))
    None)
  (defn close [self]
    (with [(java_monitor self.lockObject)]
      (when self.isAlive
        (setv self.isAlive False)
        (self.taskQueue.clear)
        (. (java_monitor self.lockObject) (notify_all))))
    None)
  (defn join [self]
    (with [(java_monitor self.lockObject)]
      (setv self.isAlive False)
      (self.taskQueue.clear)
      (. (java_monitor self.lockObject) (notify_all)))
    None)
  (defn isBusy [self]
    (when (not self.isAlive)
      (return False))
    (when (> (self.taskQueue.size) 0)
      (return True))
    (when self.runningTask
      (return True))
    (return False))
  (defn threadStarted [self]
    None)
  (defn threadStopped [self]
    (when (= self.numThreads 1)
      (setv self.isAlive False)
      (self.taskQueue.clear))
    None)
  (defn startTask [self #^ object task]
    None)
  (defn completedTask [self #^ object task]
    None)
  (defn createName [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append self.poolName) (append ThreadPool.ROOT_NAME) (appendint (or (setattr self "threadID" (if (< (setx _jo0 self.threadID) 1073741823) (+ _jo0 1) (if (!= _jo0 2147483647) (+ _jo0 1) (- 2147483648)))) _jo0)))))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(import org.allbinary.thread.NullRunnable [NullRunnable])
(import org.allbinary.thread.ThreadPoolStrings [ThreadPoolStrings])
(import org.allbinary.thread.ThreadObjectUtil [ThreadObjectUtil])
(defn _ThreadPool_NORMAL_PRIORITY []
  (return 5))

(lazy_static ThreadPool "NORMAL_PRIORITY" _ThreadPool_NORMAL_PRIORITY)

