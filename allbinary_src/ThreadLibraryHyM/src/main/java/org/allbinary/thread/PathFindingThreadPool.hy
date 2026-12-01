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
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.thread.ThreadPool [ThreadPool])
;This is mainly for network communications.
(defclass [java_inherited_overloads] PathFindingThreadPool [ThreadPool]
  (setv #^ ThreadPool instance None)
  (defn [staticmethod] getInstance []
    (return PathFindingThreadPool.instance))
  (defn __init__ [self poolName numThreads priority]
    (import org.allbinary.thread.ThreadPool [ThreadPool])
    (. (super) (__init__ poolName numThreads ThreadPool.NORMAL_PRIORITY))
    None)
  (defn runTaskWithPriority [self task]
    (java_super_call (super) "runTaskWithPriority" task)
    None)
  (defn runTask [self task]
    (java_super_call (super) "runTask" task)
    None)
  (defn startTask [self task]
    None)
  (defn completedTask [self task]
    None))

(defn _PathFindingThreadPool_instance []
  (return (PathFindingThreadPool "PathFinding" 1 1)))

(lazy_static PathFindingThreadPool "instance" _PathFindingThreadPool_instance)

