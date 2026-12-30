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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.canvas.AndroidGameStatistics [AndroidGameStatistics])
(defclass [java_inherited_overloads] ProfilingRefreshHelper [AndroidGameStatistics]
  (setv #^ ProfilingRefreshHelper instance None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "firstTime" False))
    (. (vars self) (setdefault "bestFrameProcessingTime" 0))
    (. (vars self) (setdefault "worstFrameProcessingTime" 0))
    (. (vars self) (setdefault "frameProcessingTimeElapsed" 0))
    None)
  (defn _init_fields [self]
    (setv self.firstTime True)
    (when (not-in "bestFrameProcessingTime" (vars self))
      (setv self.bestFrameProcessingTime 0))
    (when (not-in "worstFrameProcessingTime" (vars self))
      (setv self.worstFrameProcessingTime 0))
    (when (not-in "frameProcessingTimeElapsed" (vars self))
      (setv self.frameProcessingTimeElapsed 0))
    None)
  (defn [staticmethod] getInstance []
    (return ProfilingRefreshHelper.instance))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn initView [self #^ View view]
    (import android.view.View [View])
    (java_super_call (super) "initView" view)
    (setv self.frameProcessingTimeElapsed (. (self.getTimeDelayHelper) (getStartTime)))
    (setv self.bestFrameProcessingTime 2147483647)
    (setv self.worstFrameProcessingTime 0)
    None)
  (defn nextFrame [self]
    (setv self.frameProcessingTimeElapsed (- (int (* (time.time) 1000)) self.frameProcessingTimeElapsed))
    (if (!= self.firstTime True)
      (do
        (when (> self.frameProcessingTimeElapsed self.worstFrameProcessingTime)
          (setv self.worstFrameProcessingTime (if (and (<= (setx _jw self.frameProcessingTimeElapsed) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
        (when (< self.frameProcessingTimeElapsed self.bestFrameProcessingTime)
          (setv self.bestFrameProcessingTime (if (and (<= (setx _jw self.frameProcessingTimeElapsed) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
      (setv self.firstTime False))
    (java_super_call (super) "nextFrame")
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append (java_super_call (super) "toString")) (append " Worst: ") (appendint self.worstFrameProcessingTime) (append " Best: ") (appendint self.bestFrameProcessingTime)))))
  (defn __str__ [self]
    (return (self.toString))))

; from android.view.View import View
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _ProfilingRefreshHelper_instance []
  (return (ProfilingRefreshHelper)))

(lazy_static ProfilingRefreshHelper "instance" _ProfilingRefreshHelper_instance)

