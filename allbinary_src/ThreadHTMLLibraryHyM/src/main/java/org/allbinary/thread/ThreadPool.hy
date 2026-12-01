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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(defclass ThreadPool []
  (setv #^ int NORMAL_PRIORITY 5)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.NULL_RUNNABLE (NullRunnable.getInstance))
    (setv self.threadPoolStrings (ThreadPoolStrings.getInstance))
    (setv self.threadObjectUtil (ThreadObjectUtil.getInstance))
    (when (not-in "isAlive" (vars self))
      (setv self.isAlive False))
    (setv self.taskQueue (BasicArrayListD))
    (when (not-in "numThreads" (vars self))
      (setv self.numThreads 0))
    (when (not-in "runningTask" (vars self))
      (setv self.runningTask False))
    (setv self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
    None)
  (defn __init__ [self poolName numThreads priority]
    (__class__._init_fields self)
    None)
  (defn runAPriorityTask [self]
    (if (not (java_predicate self.currentPriorityRunnable "isDone"))
      (self.currentPriorityRunnable.run)
      (do
        (setv runnable (self.getTask))
        (when (= runnable self.NULL_RUNNABLE)
          (return))
        (setv self.currentPriorityRunnable runnable)
        (when (not (= self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))
          (self.currentPriorityRunnable.reset)
          (self.currentPriorityRunnable.run))))
    None)
  (defn runATask [self]
    (setv runnable (self.getTask))
    (when (is-not runnable None)
      (runnable.run))
    None)
  (defn init [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (when (not self.isAlive)
      (setv self.isAlive True)
      (setv self.taskQueue (BasicArrayListD)))
    None)
  (defn runTaskWithPriority [self task]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_runTaskWithPriority_unlocked") (__get__ self __class__)) task)))
    None)
  (defn _runTaskWithPriority_unlocked [self task]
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
      (if (= lowerPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
        (self.taskQueue.add task)
        (do
          (setv index (self.taskQueue.indexOf lowerPriorityRunnable))
          (self.taskQueue.addAt index task))))
    None)
  (defn runTask [self task]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_runTask_unlocked") (__get__ self __class__)) task)))
    None)
  (defn _runTask_unlocked [self task]
    (when (not self.isAlive)
      (self.init))
    (when (is-not task None)
      (self.taskQueue.add task))
    None)
  (defn getTask [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_getTask_unlocked") (__get__ self __class__)))))
    None)
  (defn _getTask_unlocked [self]
    (when (java_predicate self.taskQueue "isEmpty")
      (return self.NULL_RUNNABLE))
    (return (self.taskQueue.removeAt 0)))
  (defn clear [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_clear_unlocked") (__get__ self __class__)))))
    None)
  (defn _clear_unlocked [self]
    (self.taskQueue.clear)
    None)
  (defn close [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_close_unlocked") (__get__ self __class__)))))
    None)
  (defn _close_unlocked [self]
    (when self.isAlive
      (setv self.isAlive False)
      (self.taskQueue.clear)
      (setv self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))
    None)
  (defn join [self]
    (setv self.isAlive False)
    (self.taskQueue.clear)
    (setv self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE)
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
      (self.taskQueue.clear)
      (setv self.currentPriorityRunnable self.threadObjectUtil.NULL_PRIORITY_RUNNABLE))
    None)
  (defn startTask [self task]
    None)
  (defn completedTask [self task]
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(import org.allbinary.thread.NullRunnable [NullRunnable])
(import org.allbinary.thread.ThreadPoolStrings [ThreadPoolStrings])
(import org.allbinary.thread.ThreadObjectUtil [ThreadObjectUtil])

