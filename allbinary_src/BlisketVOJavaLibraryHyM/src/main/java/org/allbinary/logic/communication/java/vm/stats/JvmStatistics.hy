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
; package org.allbinary.logic.communication.java.vm.stats
(import __future__ [annotations])
(import java.lang.Runtime [Runtime])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(defclass JvmStatistics []
  (defn _init_fields [self]
    (when (not-in "runtime" (vars self))
      (setv self.runtime None))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (setv self.runtime (Runtime.getRuntime))
    None)
  (defn getFreeMemoryBytes [self]
    (return (self.runtime.freeMemory)))
  (defn getFreeMemoryKilobytes [self]
    (return (java_ldiv (self.getFreeMemoryBytes) 1024)))
  (defn getFreeMemoryMegabytes [self]
    (return (java_ldiv (self.getFreeMemoryKilobytes) 1024)))
  (defn getMaxMemoryBytes [self]
    (return (self.runtime.maxMemory)))
  (defn getMaxMemoryKilobytes [self]
    (return (java_ldiv (self.getMaxMemoryBytes) 1024)))
  (defn getMaxMemoryMegabytes [self]
    (return (java_ldiv (self.getMaxMemoryKilobytes) 1024)))
  (defn getTotalMemoryBytes [self]
    (return (self.runtime.totalMemory)))
  (defn getTotalMemoryKilobytes [self]
    (return (java_ldiv (self.getTotalMemoryBytes) 1024)))
  (defn getTotalMemoryMegabytes [self]
    (return (java_ldiv (self.getTotalMemoryKilobytes) 1024)))
  (defn getFreeMemoryBytesLong [self]
    (return (int (self.getFreeMemoryBytes))))
  (defn getFreeMemoryKilobytesLong [self]
    (return (int (self.getFreeMemoryKilobytes))))
  (defn getFreeMemoryMegabytesLong [self]
    (return (int (self.getFreeMemoryMegabytes))))
  (defn getMaxMemoryBytesLong [self]
    (return (int (self.getMaxMemoryBytes))))
  (defn getMaxMemoryKilobytesLong [self]
    (return (int (self.getMaxMemoryKilobytes))))
  (defn getMaxMemoryMegabytesLong [self]
    (return (int (self.getMaxMemoryMegabytes))))
  (defn getTotalMemoryBytesLong [self]
    (return (int (self.getTotalMemoryBytes))))
  (defn getTotalMemoryKilobytesLong [self]
    (return (int (self.getTotalMemoryKilobytes))))
  (defn getTotalMemoryMegabytesLong [self]
    (return (int (self.getTotalMemoryMegabytes))))
  (defn getFreeMemoryBytesString [self]
    (return (str (self.getFreeMemoryBytesLong))))
  (defn getFreeMemoryKilobytesString [self]
    (return (str (self.getFreeMemoryKilobytesLong))))
  (defn getFreeMemoryMegabytesString [self]
    (return (str (self.getFreeMemoryMegabytesLong))))
  (defn getMaxMemoryBytesString [self]
    (return (str (self.getMaxMemoryBytesLong))))
  (defn getMaxMemoryKilobytesString [self]
    (return (str (self.getMaxMemoryKilobytesLong))))
  (defn getMaxMemoryMegabytesString [self]
    (return (str (self.getMaxMemoryMegabytesLong))))
  (defn getTotalMemoryBytesString [self]
    (return (str (self.getTotalMemoryBytesLong))))
  (defn getTotalMemoryKilobytesString [self]
    (return (str (self.getTotalMemoryKilobytesLong))))
  (defn getTotalMemoryMegabytesString [self]
    (return (str (self.getTotalMemoryMegabytesLong))))
  (defn getNumberOfThreads [self]
    (return (Thread.activeCount)))
  (defn getNumberOfThreadsLong [self]
    (return (int (self.getNumberOfThreads))))
  (defn getNumberOfThreadsString [self]
    (return (str (self.getNumberOfThreadsLong))))
  (defn collectGarbage [self]
    (self.runtime.gc)
    None))


