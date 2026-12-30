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
(import time)
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.thread.ThreadPool [ThreadPool])
;This is mainly for network communications.
(defclass [java_inherited_overloads] SecondaryThreadPool [ThreadPool]
  (setv #^ ThreadPool instance None)
  (defn [staticmethod] getInstance []
    (return SecondaryThreadPool.instance))
  (defn __init__ [self #^ str poolName #^ int numThreads #^ int priority]
    (. (super) (__init__ poolName numThreads priority))
    None)
  (defn runTask [self #^ object task]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append (. (StringUtil.getInstance) (toString task))) (appendlong (int (int (* (time.time) 1000)))))) self self.threadPoolStrings.ADD_TASK)
    (java_super_call (super) "runTask" task)
    None)
  (defn startTask [self #^ object task]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append self.threadPoolStrings.START_TASK) (append (. (StringUtil.getInstance) (toString task))) (appendlong (int (int (* (time.time) 1000)))))) self self.commonStrings.RUN)
    None)
  (defn completedTask [self #^ object task]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (self.logUtil.putF (str (. (StringMaker) (append self.threadPoolStrings.COMPLETE_TASK) (append (. (StringUtil.getInstance) (toString task))) (appendlong (int (int (* (time.time) 1000)))))) self self.commonStrings.RUN)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _SecondaryThreadPool_instance []
  (import org.allbinary.thread.ThreadPool [ThreadPool])
  (return (SecondaryThreadPool "Secondary" 1 ThreadPool.NORMAL_PRIORITY)))

(lazy_static SecondaryThreadPool "instance" _SecondaryThreadPool_instance)

