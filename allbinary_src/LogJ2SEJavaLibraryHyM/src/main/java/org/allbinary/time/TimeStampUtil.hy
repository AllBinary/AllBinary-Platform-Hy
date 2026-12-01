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
(defclass SimpleDateFormat []
  (defn __init__ [self pattern]
    (setv self.pattern (. (pattern.replace "yyyy" "%Y") (replace "MM" "%m") (replace "dd" "%d") (replace "HH" "%H") (replace "mm" "%M") (replace "ss" "%S") (replace "SSS" "%f")))
    None)
  (defn format [self value]
    (setv pattern self.pattern)
    (when (in "%f" pattern)
      (setv pattern (pattern.replace "%f" (cut f"{value.microsecond :06d}" None 3 None))))
    (return (value.strftime pattern))))

(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass TimeStampUtil []
  (setv #^ TimeStampUtil instance None)
  (defn _init_fields [self]
    (setv self.simpleDataFormat (SimpleDateFormat "yyyy-MM-dd HH:mm:ss.SSS"))
    None)
  (defn [staticmethod] getInstance []
    (return TimeStampUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getAsString [self]
    (setv calendar (datetime.datetime.now))
    (setv date calendar)
    (return (self.simpleDataFormat.format date))))

; from java.text.SimpleDateFormat import SimpleDateFormat
; from java.util.Calendar import Calendar
; from java.util.Date import Date
(defn _TimeStampUtil_instance []
  (return (TimeStampUtil)))

(lazy_static TimeStampUtil "instance" _TimeStampUtil_instance)

