; Generated Code Do Not Modify
; package org.allbinary.time
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import datetime)
(import java.util.Calendar [Calendar])
(import java.util.TimeZone [TimeZone])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TimeTypeUtil []
  (setv #^ TimeTypeUtil instance None)
  (defn _init_fields [self]
    (setv self.NIGHT "Night")
    (setv self.DAY "Day")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return TimeTypeUtil.instance))
  (defn isNight_j0 [self]
    (setv hoursOfDay (self.getHourOfDay))
    (return (or (< hoursOfDay 6) (> hoursOfDay 18))))
  (defn getHourOfDay_j0 [self]
    (setv calendar (Calendar.getInstance))
    (return (calendar.get Calendar.HOUR_OF_DAY)))
  (defn getNightOrDay_j0 [self]
    (return (if (java_predicate self "isNight") self.NIGHT self.DAY)))
  (defn getHourOfDay_j1 [self #^ long timeInMillis]
    (setv calendar (Calendar.getInstance))
    (calendar.setTimeInMillis timeInMillis)
    (return (calendar.get Calendar.HOUR_OF_DAY)))
  (defn getHourOfDay [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getHourOfDay_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getHourOfDay #* args))))
  (defn isNight_j1 [self #^ long timeInMillis]
    (setv hoursOfDay (self.getHourOfDay timeInMillis))
    (return (or (< hoursOfDay 6) (> hoursOfDay 18))))
  (defn isNight [self #* args]
    (setv implementation (__class__.__dict__.get (+ "isNight_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (isNight #* args))))
  (defn getNightOrDay_j1 [self #^ long timeInMillis]
    (return (if (self.isNight timeInMillis) self.NIGHT self.DAY)))
  (defn getNightOrDay [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getNightOrDay_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getNightOrDay #* args)))))

; from java.util.Calendar import Calendar
; from java.util.TimeZone import TimeZone
(defn _TimeTypeUtil_instance []
  (return (TimeTypeUtil)))

(lazy_static TimeTypeUtil "instance" _TimeTypeUtil_instance)

