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
; package org.allbinary.logic.communication.log
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass LogBuffer []
  (defn _init_fields [self]
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "logEntryVector" (vars self))
      (setv self.logEntryVector None))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.logEntryVector (BasicArrayListD))
    None)
  (defn add [self #^ Log log]
    (self.logEntryVector.add log)
    None)
  (defn logAll [self]
    (setv size (self.logEntryVector.size))
    (for [index (range 0 size)]
      (setv log (self.logEntryVector.get index))
      (self.logUtil.putL log))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
(import org.allbinary.logic.communication.log.LogUtil [LogUtil])

