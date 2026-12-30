; Generated Code Do Not Modify
; package org.allbinary.time
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import datetime)
(import java.util.Calendar [Calendar])
(import org.allbinary.time.TimeTypeUtil [TimeTypeUtil])
(defclass TimeTypeTest []
  (defclass [java_inherited_overloads] TestableTimeTypeUtil [TimeTypeUtil]
    (defn _java_defaults [self]
      (. (vars self) (setdefault "hour" 0))
      None)
    (defn _init_fields [self]
      (when (not-in "hour" (vars self))
        (setv self.hour 0))
      None)
    (defn __init__ [self #^ int hour]
      (__class__._java_defaults self)
      (. (super) (__init__))
      (__class__._init_fields self)
      (setv self.hour hour)
      None)
    (defn getHourOfDay [self]
      (return self.hour)))
  (defn [staticmethod] millisForHourLocal [#^ int hour]
    (setv cal (Calendar.getInstance))
    (cal.set Calendar.HOUR_OF_DAY hour)
    (cal.set Calendar.MINUTE 0)
    (cal.set Calendar.SECOND 0)
    (cal.set Calendar.MILLISECOND 0)
    (return (cal.getTimeInMillis)))
  (defn isNight_returnsTrue_for_hours_less_than_6 [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (for [h [0 1 2 3 4 5]]
      (setv util (TimeTypeTest.TestableTimeTypeUtil h))
      (Assertions.assertTrue (java_predicate util "isNight") (+ "Expected night for hour=" (str h))))
    None)
  (defn isNight_returnsTrue_for_hours_greater_than_18 [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (for [h [19 20 21 22 23]]
      (setv util (TimeTypeTest.TestableTimeTypeUtil h))
      (Assertions.assertTrue (java_predicate util "isNight") (+ "Expected night for hour=" (str h))))
    None)
  (defn isNight_returnsFalse_for_boundary_hours_6_and_18 [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (for [h [6 18]]
      (setv util (TimeTypeTest.TestableTimeTypeUtil h))
      (Assertions.assertFalse (java_predicate util "isNight") (+ "Expected day for boundary hour=" (str h))))
    None)
  (defn getNightOrDay_returns_expected_label [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (setv nightUtil (TimeTypeTest.TestableTimeTypeUtil 0))
    (Assertions.assertEquals nightUtil.NIGHT (nightUtil.getNightOrDay))
    (setv dayUtil (TimeTypeTest.TestableTimeTypeUtil 12))
    (Assertions.assertEquals dayUtil.DAY (dayUtil.getNightOrDay))
    None)
  (defn getHourOfDay_long_converts_epoch_to_local_hour [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (setv util (TimeTypeUtil))
    (for [h [0 6 12 18 23]]
      (setv millis (TimeTypeTest.millisForHourLocal h))
      (Assertions.assertEquals h (util.getHourOfDay millis) (+ "Hour mismatch for h=" (str h))))
    None)
  (defn isNight_long_expected_ranges [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (setv util (TimeTypeUtil))
    (for [h [0 1 2 3 4 5 19 20 21 22 23]]
      (setv millis (TimeTypeTest.millisForHourLocal h))
      (Assertions.assertTrue (util.isNight millis) (+ "Expected night for hour=" (str h))))
    (for [h [6 7 12 18]]
      (setv millis (TimeTypeTest.millisForHourLocal h))
      (Assertions.assertFalse (util.isNight millis) (+ "Expected day for hour=" (str h))))
    None)
  (defn getNightOrDay_long_consistency [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (setv util (TimeTypeUtil))
    (setv nightMillis (TimeTypeTest.millisForHourLocal 0))
    (setv dayMillis (TimeTypeTest.millisForHourLocal 12))
    (Assertions.assertEquals util.NIGHT (util.getNightOrDay nightMillis))
    (Assertions.assertEquals util.DAY (util.getNightOrDay dayMillis))
    None)
  (defn boundaries_day_for_long_based_api [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (setv util (TimeTypeUtil))
    (for [h [6 18]]
      (setv millis (TimeTypeTest.millisForHourLocal h))
      (Assertions.assertFalse (util.isNight millis))
      (Assertions.assertEquals util.DAY (util.getNightOrDay millis)))
    None)
  (defn constants_accessible_and_stable [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (setv util (TimeTypeUtil))
    (Assertions.assertEquals "Night" util.NIGHT)
    (Assertions.assertEquals "Day" util.DAY)
    None)
  (defn getInstance_returns_same_singleton [self]
    (import org.junit.jupiter.api.Assertions [Assertions])
    (import org.junit.jupiter.api.DisplayName [DisplayName])
    (import org.junit.jupiter.api.Test [Test])
    (setv a (TimeTypeUtil.getInstance))
    (setv b (TimeTypeUtil.getInstance))
    (Assertions.assertSame a b)
    None))

; from java.util.Calendar import Calendar
; from org.junit.jupiter.api.Assertions import Assertions
; from org.junit.jupiter.api.DisplayName import DisplayName
; from org.junit.jupiter.api.Test import Test

