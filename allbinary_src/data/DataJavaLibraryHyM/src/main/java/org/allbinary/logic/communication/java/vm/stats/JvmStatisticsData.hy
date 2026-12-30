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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass JvmStatisticsData []
  (setv #^ str JVM_STATISTICS "JVM_STATISTICS_")
  (setv #^ str NAME None)
  (setv #^ str TOTAL_MEMORY_BYTES None)
  (setv #^ str TOTAL_MEMORY_KILOBYTES None)
  (setv #^ str TOTAL_MEMORY_MEGABYTES None)
  (setv #^ str FREE_MEMORY_BYTES None)
  (setv #^ str FREE_MEMORY_KILOBYTES None)
  (setv #^ str FREE_MEMORY_MEGABYTES None)
  (setv #^ str MAX_MEMORY_BYTES None)
  (setv #^ str MAX_MEMORY_KILOBYTES None)
  (setv #^ str MAX_MEMORY_MEGABYTES None)
  (setv #^ str NUMBER_OF_THREADS None)
  (defn __init__ [self]
    (. (super) (__init__))
    None))

(defn _JvmStatisticsData_NAME []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "NAME")))

(lazy_static JvmStatisticsData "NAME" _JvmStatisticsData_NAME)
(defn _JvmStatisticsData_TOTAL_MEMORY_BYTES []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "TOTAL_MEMORY_BYTES")))

(lazy_static JvmStatisticsData "TOTAL_MEMORY_BYTES" _JvmStatisticsData_TOTAL_MEMORY_BYTES)
(defn _JvmStatisticsData_TOTAL_MEMORY_KILOBYTES []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "TOTAL_MEMORY_KILOBYTES")))

(lazy_static JvmStatisticsData "TOTAL_MEMORY_KILOBYTES" _JvmStatisticsData_TOTAL_MEMORY_KILOBYTES)
(defn _JvmStatisticsData_TOTAL_MEMORY_MEGABYTES []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "TOTAL_MEMORY_MEGABYTES")))

(lazy_static JvmStatisticsData "TOTAL_MEMORY_MEGABYTES" _JvmStatisticsData_TOTAL_MEMORY_MEGABYTES)
(defn _JvmStatisticsData_FREE_MEMORY_BYTES []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "FREE_MEMORY_BYTES")))

(lazy_static JvmStatisticsData "FREE_MEMORY_BYTES" _JvmStatisticsData_FREE_MEMORY_BYTES)
(defn _JvmStatisticsData_FREE_MEMORY_KILOBYTES []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "FREE_MEMORY_KILOBYTES")))

(lazy_static JvmStatisticsData "FREE_MEMORY_KILOBYTES" _JvmStatisticsData_FREE_MEMORY_KILOBYTES)
(defn _JvmStatisticsData_FREE_MEMORY_MEGABYTES []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "FREE_MEMORY_MEGABYTES")))

(lazy_static JvmStatisticsData "FREE_MEMORY_MEGABYTES" _JvmStatisticsData_FREE_MEMORY_MEGABYTES)
(defn _JvmStatisticsData_MAX_MEMORY_BYTES []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "MAX_MEMORY_BYTES")))

(lazy_static JvmStatisticsData "MAX_MEMORY_BYTES" _JvmStatisticsData_MAX_MEMORY_BYTES)
(defn _JvmStatisticsData_MAX_MEMORY_KILOBYTES []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "MAX_MEMORY_KILOBYTES")))

(lazy_static JvmStatisticsData "MAX_MEMORY_KILOBYTES" _JvmStatisticsData_MAX_MEMORY_KILOBYTES)
(defn _JvmStatisticsData_MAX_MEMORY_MEGABYTES []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "MAX_MEMORY_MEGABYTES")))

(lazy_static JvmStatisticsData "MAX_MEMORY_MEGABYTES" _JvmStatisticsData_MAX_MEMORY_MEGABYTES)
(defn _JvmStatisticsData_NUMBER_OF_THREADS []
  (return (+ (if (is-not JvmStatisticsData.JVM_STATISTICS None) JvmStatisticsData.JVM_STATISTICS "null") "NUMBER_OF_THREADS")))

(lazy_static JvmStatisticsData "NUMBER_OF_THREADS" _JvmStatisticsData_NUMBER_OF_THREADS)

