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
; package org.allbinary.canvas
(import __future__ [annotations])
(import time)
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.displayable.MyCanvas [MyCanvas])
(import org.allbinary.thread.RunnableInterface [RunnableInterface])
(defclass [java_inherited_overloads] RunnableCanvas [#* (java_bases MyCanvas RunnableInterface)]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "nullUtil" None))
    (. (vars self) (setdefault "stdUtil" None))
    (. (vars self) (setdefault "systemWrapper" None))
    (. (vars self) (setdefault "tsUtil" None))
    (. (vars self) (setdefault "thread" None))
    (. (vars self) (setdefault "currentThread" None))
    (. (vars self) (setdefault "running" False))
    (. (vars self) (setdefault "loopTimeHelper" None))
    (. (vars self) (setdefault "runnableCanvasRefreshHelper" None))
    (. (vars self) (setdefault "commonLabels" None))
    (. (vars self) (setdefault "threadObjectUtil" None))
    (. (vars self) (setdefault "SET_RUNNING" None))
    (. (vars self) (setdefault "IS_RUNNING" None))
    (. (vars self) (setdefault "THREAD" None))
    (. (vars self) (setdefault "NOT_EQUAL" None))
    (. (vars self) (setdefault "PAUSE_SLEEP" None))
    (. (vars self) (setdefault "START_PAUSE" None))
    (. (vars self) (setdefault "END_PAUSE" None))
    (. (vars self) (setdefault "PROCESS_LOOP_SLEEP" None))
    (. (vars self) (setdefault "pauseWait" 0))
    (. (vars self) (setdefault "notified" False))
    None)
  (defn _init_fields [self]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.game.displayable.canvas.NullWaitGameRunnable [NullWaitGameRunnable])
    (import org.allbinary.logic.ABSystemWrapper [ABSystemWrapper])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.thread.NullThread [NullThread])
    (import org.allbinary.thread.ThreadObjectUtil [ThreadObjectUtil])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (setv self.nullUtil (NullUtil.getInstance))
    (setv self.stdUtil (StdUtil.getInstance))
    (setv self.systemWrapper (ABSystemWrapper.getInstance))
    (setv self.tsUtil (TsUtil.getInstance))
    (setv self.thread NullThread.NULL_THREAD)
    (setv self.currentThread NullThread.NULL_THREAD)
    (when (not-in "running" (vars self))
      (setv self.running False))
    (setv self.loopTimeHelper (TimeDelayHelper (. (NullWaitGameRunnable.getInstance) WAIT)))
    (setv self.runnableCanvasRefreshHelper (Processor.getInstance))
    (setv self.commonLabels (CommonLabels.getInstance))
    (setv self.threadObjectUtil (ThreadObjectUtil.getInstance))
    (setv self.SET_RUNNING "setRunning")
    (setv self.IS_RUNNING "isRunning")
    (setv self.THREAD "Thread: ")
    (setv self.NOT_EQUAL " != ")
    (setv self.PAUSE_SLEEP "pause sleep")
    (setv self.START_PAUSE "start pause - game thread sleep at: ")
    (setv self.END_PAUSE "end pause - game thread sleep at: ")
    (setv self.PROCESS_LOOP_SLEEP "processLoopSleep")
    (setv self.pauseWait 0)
    (setv self.notified False)
    None)
  (defn __init__ [self commandListener childNameList hasParam]
    (__class__._java_defaults self)
    (import org.allbinary.canvas.RunnableCanvasRefreshHelper [RunnableCanvasRefreshHelper])
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (. (super) (__init__ (. (CommonStrings.getInstance) UNKNOWN) childNameList))
    (__class__._init_fields self)
    (self.logUtil.putF (str (. (StringMaker) (append "RunnableCanvas delay: ") (appendint (int self.loopTimeHelper.delay)))) self self.commonStrings.CONSTRUCTOR)
    (setv self.runnableCanvasRefreshHelper (RunnableCanvasRefreshHelper self))
    (cond
      (is-not commandListener None)
        (self.initCommands commandListener)
      hasParam
        (self.logUtil.putF "commandListener was null" self "initCommands"))
    None)
  (defn initCommands [self cmdListener]
    (import javax.microedition.lcdui.CommandListener [CommandListener])
    (self.logUtil.putF self.commonStrings.NOT_IMPLEMENTED self "initCommands")
    None)
  (defn isMainCanvas [self]
    (if (is-not (self.getCustomCommandListener) None)
      (return True)
      (return False))
    None)
  (defn setThread [self thread]
    (setv self.thread thread)
    None)
  (defn setRunning [self running]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.thread.NullThread [NullThread])
    (setv self.running running)
    (when (not self.running)
      (setv self.thread NullThread.NULL_THREAD)
      (with [(java_monitor self)]
        (self.threadObjectUtil.notifyObject self)))
    (self.logUtil.putF (str (. (StringMaker) (append self.IS_RUNNING) (appendboolean self.running))) self self.SET_RUNNING)
    None)
  (defn isRunning [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_isRunning_unlocked") (__get__ self __class__)))))
    None)
  (defn _isRunning_unlocked [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (if (= self.thread self.currentThread)
      (return self.running)
      (do
        (setv stringBuffer (StringMaker))
        (stringBuffer.append self.THREAD)
        (when (is-not self.thread None)
          (stringBuffer.append (str self.thread)))
        (stringBuffer.append self.NOT_EQUAL)
        (when (is-not self.currentThread None)
          (stringBuffer.append (. (StringUtil.getInstance) (toString self.currentThread))))
        (self.logUtil.putF (str stringBuffer) self self.IS_RUNNING)
        (return False)))
    None)
  (defn getLoopTimeHelperP [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (return self.loopTimeHelper))
  (defn setWait [self wait]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv self.loopTimeHelper.delay wait)
    (setv self.pauseWait (* wait 3))
    (self.logUtil.putF (str (. (StringMaker) (append "setWait - delay: ") (appendint (int self.loopTimeHelper.delay)))) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn getWait [self]
    (return self.loopTimeHelper.delay))
  (defn setCurrentThread [self]
    (setv self.currentThread (threading.current_thread))
    None)
  (defn setCurrentThreadFake [self]
    (setv self.currentThread self.thread)
    None)
  (defn showNotify [self]
    (try
      (self.stopWaiting)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "showNotify" e)))
    None)
  (setv _declared_showNotify showNotify)
  (defn showNotify [self #* args #** kwargs]
    (when (and (= (+ (len args) (len kwargs)) 0) (or kwargs True))
      (return (__class__._declared_showNotify self #* args #** kwargs)))
    (return (. (super) (showNotify #* args #** kwargs))))
  (defn stopWaiting [self]
    (setv self.notified True)
    (with [(java_monitor self)]
      (self.threadObjectUtil.notifyObject self))
    (self.repaint)
    None)
  (defn waitOnNotify [self wait]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_waitOnNotify_unlocked") (__get__ self __class__)) wait)))
    None)
  (defn _waitOnNotify_unlocked [self wait]
    (when (not self.notified)
      (if (> wait 0)
        (self.threadObjectUtil.waitObjectFor self wait)
        (self.threadObjectUtil.waitObject self)))
    None)
  (defn processSleep [self]
    (time.sleep (/ self.pauseWait 1000))
    None)
  (defn isPausable [self]
    (return False))
  (defn processGameSleep [self sleep]
    (time.sleep (/ sleep 1000))
    None)
  (defn processLoopSleep [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.runnableCanvasRefreshHelper.process)
    (when (java_predicate self "isPaused")
      (setv stringMaker (StringMaker))
      (when (and (java_predicate self "isRunning") (not (java_predicate self "isSingleThread")))
        (stringMaker.delete 0 (stringMaker.length))
        (setv currentTimeMillis (self.systemWrapper.currentTimeMillis))
        (self.logUtil.putF (str (. (stringMaker.append self.START_PAUSE) (appendlong currentTimeMillis) (append self.PAUSE_SLEEP) (appendlong self.pauseWait))) self self.PROCESS_LOOP_SLEEP)
        (while (and (java_predicate self "isPaused") (java_predicate self "isRunning") (not (java_predicate self "isSingleThread")))
          (self.processSleep)
          (when (not (java_predicate self "isPausable"))
            (stringMaker.delete 0 (stringMaker.length))
            (self.logUtil.putF (str (. (stringMaker.append self.END_PAUSE) (appendlong currentTimeMillis))) self self.PROCESS_LOOP_SLEEP)
            (return)))))
    (setv elapsedTime (self.loopTimeHelper.getElapsedTNT))
    (setv wait (int self.loopTimeHelper.delay))
    (if (> elapsedTime wait)
      (setv elapsedTime wait)
      (self.processGameSleep (- wait elapsedTime)))
    None)
  (defn isSingleThread [self]
    (return False))
  (defn run [self]
    (self.setCurrentThread)
    None)
  (defn end2 [self]
    None)
  (defn getType [self]
    (return (- 1))))

; from javax.microedition.lcdui.CommandListener import CommandListener
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.game.displayable.canvas.NullWaitGameRunnable import NullWaitGameRunnable
; from org.allbinary.logic.ABSystemWrapper import ABSystemWrapper
; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.NullThread import NullThread
; from org.allbinary.thread.ThreadObjectUtil import ThreadObjectUtil
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList
(import org.allbinary.canvas.Processor [Processor])

