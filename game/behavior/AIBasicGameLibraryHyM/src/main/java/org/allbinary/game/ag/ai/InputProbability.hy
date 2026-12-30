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
; package org.allbinary.game.ag.ai
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InputProbability []
  (setv #^ int INPUT_PROBABILITY None)
  (defn _init_fields [self]
    (when (not-in "likelyhoodIntegerArray" (vars self))
      (setv self.likelyhoodIntegerArray None))
    (when (not-in "repeatLikelyhoodIntegerArray" (vars self))
      (setv self.repeatLikelyhoodIntegerArray None))
    (when (not-in "max" (vars self))
      (setv self.max 0))
    (when (not-in "timeDelayHelper" (vars self))
      (setv self.timeDelayHelper None))
    None)
  (defn __init__ [self #^ (get list (get list int)) likelyhoodIntegerArray #^ (get list int) repeatLikelyhoodIntegerArray #^ int max #^ TimeDelayHelper timeDelayHelper]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (__class__._init_fields self)
    (setv self.likelyhoodIntegerArray likelyhoodIntegerArray)
    (setv self.repeatLikelyhoodIntegerArray repeatLikelyhoodIntegerArray)
    (setv self.max max)
    (setv self.timeDelayHelper timeDelayHelper)
    None)
  (defn getLikelyhoodIntegerArray [self]
    (return self.likelyhoodIntegerArray))
  (defn getRepeatLikelyhoodIntegerArray [self]
    (return self.repeatLikelyhoodIntegerArray))
  (defn getMax [self]
    (return self.max))
  (defn getTimeDelayHelper [self]
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (return self.timeDelayHelper))
  (defn toHashtable [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (setv hashtable (. (StdUtil.getInstance) (createHashtable)))
    (hashtable.put InputProbability.INPUT_PROBABILITY self)
    (return hashtable)))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _InputProbability_INPUT_PROBABILITY []
  (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
  (return (. (SmallIntegerSingletonFactory.getInstance) (getAt 0))))

(lazy_static InputProbability "INPUT_PROBABILITY" _InputProbability_INPUT_PROBABILITY)

