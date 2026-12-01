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
(import java.lang.JavaRuntimeStatic [lazy_static])
;NoPlatform
(defclass LogFormatUtil []
  (setv #^ LogFormatUtil instance None)
  (defn [staticmethod] getInstance []
    (return LogFormatUtil.instance))
  (defn __init__ [self]
    None)
  (defn get [self className functionName specialMessage exception]
    (raise (RuntimeError)))
  (defn getS [self className functionName specialMessage]
    (raise (RuntimeError)))
  (defn getO [self exception]
    (raise (RuntimeError))))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.java.exception.ExceptionUtil import ExceptionUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.time.TimeStampUtil import TimeStampUtil
(defn _LogFormatUtil_instance []
  (return (LogFormatUtil)))

(lazy_static LogFormatUtil "instance" _LogFormatUtil_instance)

