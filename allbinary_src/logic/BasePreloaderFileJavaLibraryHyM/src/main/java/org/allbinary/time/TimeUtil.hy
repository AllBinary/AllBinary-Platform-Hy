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
(defclass TimeUtil []
  (setv #^ TimeUtil instance None)
  (setv #^ datetime.datetime calendar None)
  (defn [staticmethod] getInstance []
    (return TimeUtil.instance))
  (defn setCalendar [self calendar yearString monthString dayString hourString]
    (setv year (int (int yearString)))
    (setv month (int (int monthString)))
    (setv day (int (int dayString)))
    (setv hour (int (int hourString)))
    (calendar.set year month day hour 0)
    None)
  (defn setCalendarWithTime [self calendar yearString monthString dayString hourString minuteString secondString]
    (setv year (int (int yearString)))
    (setv month (int (int monthString)))
    (setv day (int (int dayString)))
    (setv hour (int (int hourString)))
    (setv minute (int (int minuteString)))
    (setv second (int (int secondString)))
    (calendar.set year month day hour minute second)
    None)
  (defn setExpirationCalendar [self calendar yearsString monthsString daysString hoursString minutesString secondsString]
    (setv year (+ (calendar.get Calendar.YEAR) (int (int yearsString))))
    (setv month (+ (calendar.get Calendar.MONTH) (int (int monthsString))))
    (setv day (+ (calendar.get Calendar.DAY_OF_MONTH) (int (int daysString))))
    (setv hour (+ (calendar.get Calendar.HOUR) (int (int hoursString))))
    (setv minute (+ (calendar.get Calendar.MINUTE) (int (int minutesString))))
    (setv second (+ (calendar.get Calendar.SECOND) (int (int secondsString))))
    (calendar.set year month day hour minute second)
    None)
  (defn getTotalTime [self yearString monthString dayString hourString minuteString secondString]
    (setv time (TimeUtil.calendar.getTimeInMillis))
    (self.setExpirationCalendar TimeUtil.calendar yearString monthString dayString hourString minuteString secondString)
    (setv timeDelta (TimeUtil.calendar.getTimeInMillis))
    (return (- timeDelta time))))

; from java.util.Calendar import Calendar
(defn _TimeUtil_instance []
  (return (TimeUtil)))

(lazy_static TimeUtil "instance" _TimeUtil_instance)
(defn _TimeUtil_calendar []
  (return (datetime.datetime.now)))

(lazy_static TimeUtil "calendar" _TimeUtil_calendar)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.util.Calendar [Calendar])

