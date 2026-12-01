; Generated Code Do Not Modify
; package org.allbinary.time
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import datetime)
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
    (setv calendar (datetime.datetime.now))
    (return (calendar.get Calendar.HOUR_OF_DAY)))
  (defn getNightOrDay_j0 [self]
    (return (if (java_predicate self "isNight") self.NIGHT self.DAY)))
  (defn getHourOfDay_j1 [self timeInMillis]
    (setv calendar (datetime.datetime.now))
    (calendar.setTimeInMillis timeInMillis)
    (return (calendar.get Calendar.HOUR_OF_DAY)))
  (defn getHourOfDay [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getHourOfDay_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getHourOfDay #* args))))
  (defn isNight_j1 [self timeInMillis]
    (setv hoursOfDay (self.getHourOfDay timeInMillis))
    (return (or (< hoursOfDay 6) (> hoursOfDay 18))))
  (defn isNight [self #* args]
    (setv implementation (__class__.__dict__.get (+ "isNight_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (isNight #* args))))
  (defn getNightOrDay_j1 [self timeInMillis]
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
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.util.Calendar [Calendar])

