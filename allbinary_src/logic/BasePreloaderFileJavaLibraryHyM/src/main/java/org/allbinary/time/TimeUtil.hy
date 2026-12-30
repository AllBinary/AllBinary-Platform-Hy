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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TimeUtil []
  (setv #^ TimeUtil instance None)
  (setv #^ Calendar calendar None)
  (defn [staticmethod] getInstance []
    (return TimeUtil.instance))
  (defn setCalendar [self #^ Calendar calendar #^ str yearString #^ str monthString #^ str dayString #^ str hourString]
    (setv year (int (int yearString)))
    (setv month (int (int monthString)))
    (setv day (int (int dayString)))
    (setv hour (int (int hourString)))
    (calendar.set year month day hour 0)
    None)
  (defn setCalendarWithTime [self #^ Calendar calendar #^ str yearString #^ str monthString #^ str dayString #^ str hourString #^ str minuteString #^ str secondString]
    (setv year (int (int yearString)))
    (setv month (int (int monthString)))
    (setv day (int (int dayString)))
    (setv hour (int (int hourString)))
    (setv minute (int (int minuteString)))
    (setv second (int (int secondString)))
    (calendar.set year month day hour minute second)
    None)
  (defn setExpirationCalendar [self #^ Calendar calendar #^ str yearsString #^ str monthsString #^ str daysString #^ str hoursString #^ str minutesString #^ str secondsString]
    (setv year (+ (calendar.get Calendar.YEAR) (int (int yearsString))))
    (setv month (+ (calendar.get Calendar.MONTH) (int (int monthsString))))
    (setv day (+ (calendar.get Calendar.DAY_OF_MONTH) (int (int daysString))))
    (setv hour (+ (calendar.get Calendar.HOUR) (int (int hoursString))))
    (setv minute (+ (calendar.get Calendar.MINUTE) (int (int minutesString))))
    (setv second (+ (calendar.get Calendar.SECOND) (int (int secondsString))))
    (calendar.set year month day hour minute second)
    None)
  (defn getTotalTime [self #^ str yearString #^ str monthString #^ str dayString #^ str hourString #^ str minuteString #^ str secondString]
    (setv time (TimeUtil.calendar.getTimeInMillis))
    (self.setExpirationCalendar TimeUtil.calendar yearString monthString dayString hourString minuteString secondString)
    (setv timeDelta (TimeUtil.calendar.getTimeInMillis))
    (return (if (and (<= (setx _jw (- timeDelta time)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))))

; from java.util.Calendar import Calendar
(defn _TimeUtil_instance []
  (return (TimeUtil)))

(lazy_static TimeUtil "instance" _TimeUtil_instance)
(defn _TimeUtil_calendar []
  (return (Calendar.getInstance)))

(lazy_static TimeUtil "calendar" _TimeUtil_calendar)

