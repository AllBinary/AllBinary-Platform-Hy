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
(import datetime)
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass TimeStampUtil []
  (setv #^ TimeStampUtil instance None)
  (defn [staticmethod] getInstance []
    (return TimeStampUtil.instance))
  (defn __init__ [self]
    None)
  (defn getAsString [self]
    (setv calendar (datetime.datetime.now))
    (setv date calendar)
    (return (str date))))

; from java.util.Calendar import Calendar
; from java.util.Date import Date
(defn _TimeStampUtil_instance []
  (return (TimeStampUtil)))

(lazy_static TimeStampUtil "instance" _TimeStampUtil_instance)

