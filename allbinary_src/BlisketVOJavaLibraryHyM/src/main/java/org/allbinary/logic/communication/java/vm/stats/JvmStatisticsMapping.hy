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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(import org.allbinary.logic.communication.java.vm.stats.JvmStatistics [JvmStatistics])
(defclass [java_inherited_overloads] JvmStatisticsMapping [#* (java_bases JvmStatistics TableMappingInterface)]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn toHashMap [self]
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put JvmStatisticsData.FREE_MEMORY_BYTES (self.getFreeMemoryBytesString))
    (hashMap.put JvmStatisticsData.FREE_MEMORY_KILOBYTES (self.getFreeMemoryKilobytesString))
    (hashMap.put JvmStatisticsData.FREE_MEMORY_MEGABYTES (self.getFreeMemoryMegabytesString))
    (hashMap.put JvmStatisticsData.MAX_MEMORY_BYTES (self.getMaxMemoryBytesString))
    (hashMap.put JvmStatisticsData.MAX_MEMORY_KILOBYTES (self.getMaxMemoryKilobytesString))
    (hashMap.put JvmStatisticsData.MAX_MEMORY_MEGABYTES (self.getMaxMemoryMegabytesString))
    (hashMap.put JvmStatisticsData.NUMBER_OF_THREADS (self.getNumberOfThreadsString))
    (hashMap.put JvmStatisticsData.TOTAL_MEMORY_BYTES (self.getTotalMemoryBytesString))
    (hashMap.put JvmStatisticsData.TOTAL_MEMORY_KILOBYTES (self.getTotalMemoryKilobytesString))
    (hashMap.put JvmStatisticsData.TOTAL_MEMORY_MEGABYTES (self.getTotalMemoryMegabytesString))
    (return hashMap))
  (defn getKey [self]
    (import org.allbinary.logic.communication.java.vm.stats.JvmStatisticsData [JvmStatisticsData])
    (return JvmStatisticsData.NAME))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv vector (BasicArrayListD))
    (vector.add (self.getFreeMemoryBytesString))
    (vector.add (self.getFreeMemoryKilobytesString))
    (vector.add (self.getFreeMemoryMegabytesString))
    (vector.add (self.getMaxMemoryBytesString))
    (vector.add (self.getMaxMemoryKilobytesString))
    (vector.add (self.getMaxMemoryMegabytesString))
    (vector.add (self.getNumberOfThreadsString))
    (vector.add (self.getTotalMemoryBytesString))
    (vector.add (self.getTotalMemoryKilobytesString))
    (vector.add (self.getTotalMemoryMegabytesString))
    (return vector)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil

