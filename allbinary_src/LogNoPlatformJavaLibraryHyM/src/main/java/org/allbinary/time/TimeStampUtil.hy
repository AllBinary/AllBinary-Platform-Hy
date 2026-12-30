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
; package org.allbinary.time
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import datetime)
(import java.util.Calendar [Calendar])
(import java.util.Date [Date])
(import java.lang.JavaRuntimeStatic [lazy_static])
;NoPlatform
(defclass TimeStampUtil []
  (setv #^ TimeStampUtil instance None)
  (defn [staticmethod] getInstance []
    (return TimeStampUtil.instance))
  (defn __init__ [self]
    None)
  (defn getAsString [self]
    (raise (RuntimeError))))

; from java.util.Calendar import Calendar
; from java.util.Date import Date
(defn _TimeStampUtil_instance []
  (return (TimeStampUtil)))

(lazy_static TimeStampUtil "instance" _TimeStampUtil_instance)

