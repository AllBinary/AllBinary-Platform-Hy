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
; package org.allbinary.logic.system.hardware.components.linux
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CpuInfo []
  (setv #^ CpuInfo PROCESSOR None)
  (setv #^ CpuInfo VENDORID None)
  (setv #^ CpuInfo CPUFAMILY None)
  (setv #^ CpuInfo MODEL None)
  (setv #^ CpuInfo MODELNAME None)
  (setv #^ CpuInfo STEPPING None)
  (setv #^ CpuInfo CPUMHZ None)
  (setv #^ CpuInfo CACHESIZE None)
  (setv #^ CpuInfo FDIVBUG None)
  (setv #^ CpuInfo HLTBUG None)
  (setv #^ CpuInfo F00FBUG None)
  (setv #^ CpuInfo COMABUG None)
  (setv #^ CpuInfo FPU None)
  (setv #^ CpuInfo FPUEXCEPTION None)
  (setv #^ CpuInfo CPUIDLEVEL None)
  (setv #^ CpuInfo WP None)
  (setv #^ CpuInfo FLAGS None)
  (setv #^ CpuInfo BOGOMIPS None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self #^ str name]
    (__class__._init_fields self)
    (setv self.name name)
    None)
  (defn toString [self]
    (return self.name))
  (defn __str__ [self]
    (return (self.toString))))

(defn _CpuInfo_PROCESSOR []
  (return (CpuInfo "processor")))

(lazy_static CpuInfo "PROCESSOR" _CpuInfo_PROCESSOR)
(defn _CpuInfo_VENDORID []
  (return (CpuInfo "vendor_id")))

(lazy_static CpuInfo "VENDORID" _CpuInfo_VENDORID)
(defn _CpuInfo_CPUFAMILY []
  (return (CpuInfo "cpu family")))

(lazy_static CpuInfo "CPUFAMILY" _CpuInfo_CPUFAMILY)
(defn _CpuInfo_MODEL []
  (return (CpuInfo "model")))

(lazy_static CpuInfo "MODEL" _CpuInfo_MODEL)
(defn _CpuInfo_MODELNAME []
  (return (CpuInfo "model name")))

(lazy_static CpuInfo "MODELNAME" _CpuInfo_MODELNAME)
(defn _CpuInfo_STEPPING []
  (return (CpuInfo "stepping")))

(lazy_static CpuInfo "STEPPING" _CpuInfo_STEPPING)
(defn _CpuInfo_CPUMHZ []
  (return (CpuInfo "cpu MHz")))

(lazy_static CpuInfo "CPUMHZ" _CpuInfo_CPUMHZ)
(defn _CpuInfo_CACHESIZE []
  (return (CpuInfo "cache size")))

(lazy_static CpuInfo "CACHESIZE" _CpuInfo_CACHESIZE)
(defn _CpuInfo_FDIVBUG []
  (return (CpuInfo "fdiv_bug")))

(lazy_static CpuInfo "FDIVBUG" _CpuInfo_FDIVBUG)
(defn _CpuInfo_HLTBUG []
  (return (CpuInfo "hlt_bug")))

(lazy_static CpuInfo "HLTBUG" _CpuInfo_HLTBUG)
(defn _CpuInfo_F00FBUG []
  (return (CpuInfo "f00f_bug")))

(lazy_static CpuInfo "F00FBUG" _CpuInfo_F00FBUG)
(defn _CpuInfo_COMABUG []
  (return (CpuInfo "coma_bug")))

(lazy_static CpuInfo "COMABUG" _CpuInfo_COMABUG)
(defn _CpuInfo_FPU []
  (return (CpuInfo "fpu")))

(lazy_static CpuInfo "FPU" _CpuInfo_FPU)
(defn _CpuInfo_FPUEXCEPTION []
  (return (CpuInfo "fpu_exception")))

(lazy_static CpuInfo "FPUEXCEPTION" _CpuInfo_FPUEXCEPTION)
(defn _CpuInfo_CPUIDLEVEL []
  (return (CpuInfo "cache size")))

(lazy_static CpuInfo "CPUIDLEVEL" _CpuInfo_CPUIDLEVEL)
(defn _CpuInfo_WP []
  (return (CpuInfo "yes")))

(lazy_static CpuInfo "WP" _CpuInfo_WP)
(defn _CpuInfo_FLAGS []
  (return (CpuInfo "flags")))

(lazy_static CpuInfo "FLAGS" _CpuInfo_FLAGS)
(defn _CpuInfo_BOGOMIPS []
  (return (CpuInfo "bogomips")))

(lazy_static CpuInfo "BOGOMIPS" _CpuInfo_BOGOMIPS)

