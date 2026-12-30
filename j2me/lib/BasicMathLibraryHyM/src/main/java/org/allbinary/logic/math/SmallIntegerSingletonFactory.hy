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
; package org.allbinary.logic.math
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SmallIntegerSingletonFactory []
  (setv #^ SmallIntegerSingletonFactory instance None)
  (defn _init_fields [self]
    (setv self.NEGATIVE_MAX 500)
    (setv self.POSITIVE_MAX 0x2d1)
    (setv self.INTEGER_ARRAY (* [None] (- (& (+ self.NEGATIVE_MAX self.POSITIVE_MAX 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.STRING_ARRAY (* [None] (- (& (+ self.NEGATIVE_MAX self.POSITIVE_MAX 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.MIN 0)
    (setv self.lastMin 0)
    (setv self.lastNegativeMin 0)
    None)
  (defn [staticmethod] getInstance []
    (return SmallIntegerSingletonFactory.instance))
  (defn getMin [self]
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv minAllowed (self.getMinAllowed))
    (when (<= self.MIN minAllowed)
      (cond
        (java_predicate J2MEUtil "isJ2ME")
          None
        (java_predicate AndroidUtil "isAndroid")
          (do
            (setv logUtil (LogUtil.getInstance))
            (logUtil.putF (str (. (StringMaker) (append "Android InputFactory was initialized before GameMidlet: ") (appendint self.MIN))) self "getMin")
            (self.initWithRange 0x291 6))
        True
          (do
            (setv logUtil (LogUtil.getInstance))
            (logUtil.putF (str (. (StringMaker) (append "InputFactory was initialized before GameMidlet or KeyFactoryInitializer - Currently this is occurs on JS build by TouchMotionGestureFactory constructor: ") (appendint self.MIN))) self "getMin")
            (self.initWithRange 0x2d0 6))))
    (when (<= self.MIN minAllowed)
      (setv logUtil (LogUtil.getInstance))
      (logUtil.put "This means you loaded the InputFactory before determining the platform input size requirements." self "getMin" (Exception)))
    (return self.MIN))
  (defn getMinAllowed [self]
    (import org.allbinary.AndroidUtil [AndroidUtil])
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (if (java_predicate J2MEUtil "isJ2ME")
      (return 0)
      (if (java_predicate AndroidUtil "isAndroid")
        (return 0x101)
        (return 23)))
    None)
  (defn initWithRange [self #^ int value #^ int negativeValue]
    (for [index (range (if (and (<= (setx _jw (- value 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- self.lastMin 1) (- 1))]
      (self.INTEGER_ARRAY.__setitem__ (+ index self.NEGATIVE_MAX) (int index)))
    (for [index (range (if (and (<= (setx _jw (- negativeValue 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- self.lastNegativeMin 1) (- 1))]
      (self.INTEGER_ARRAY.__setitem__ index (int (if (and (<= (setx _jw (- index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
    (when (< self.lastMin value)
      (setv self.lastMin value)
      (setv self.MIN value))
    (when (< self.lastNegativeMin negativeValue)
      (setv self.lastNegativeMin negativeValue))
    None)
  (defn init [self]
    (when (or (< self.lastMin self.POSITIVE_MAX) (< self.lastNegativeMin self.NEGATIVE_MAX))
      (for [index (range (if (and (<= (setx _jw (- self.POSITIVE_MAX 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- self.lastMin 1) (- 1))]
        (self.INTEGER_ARRAY.__setitem__ (+ index self.NEGATIVE_MAX) (int index)))
      (for [index (range (if (and (<= (setx _jw (- self.NEGATIVE_MAX 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- self.lastNegativeMin 1) (- 1))]
        (self.INTEGER_ARRAY.__setitem__ index (int (if (and (<= (setx _jw (- index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
      (setv self.lastMin self.POSITIVE_MAX)
      (setv self.MIN self.lastMin)
      (setv self.lastNegativeMin self.NEGATIVE_MAX))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (self.initWithRange 23 0)
    None)
  (defn getAt [self #^ int index]
    (return (get self.INTEGER_ARRAY (+ index self.NEGATIVE_MAX))))
  (defn getAtNoThrow [self #^ int index]
    (when (> (if (and (<= (setx _jw (+ index self.NEGATIVE_MAX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- (len self.INTEGER_ARRAY) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (return (get self.INTEGER_ARRAY (+ (- 1) self.NEGATIVE_MAX))))
    (return (get self.INTEGER_ARRAY (+ index self.NEGATIVE_MAX))))
  (defn createInstance [self #^ int index]
    (setv integer (self.getAt index))
    (when (is integer None)
      (setv integer (int index)))
    (return integer))
  (defn getString [self #^ int index]
    (setv i (if (and (<= (setx _jw (+ index self.NEGATIVE_MAX)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (when (is (get self.STRING_ARRAY i) None)
      (self.STRING_ARRAY.__setitem__ i (str (get self.INTEGER_ARRAY i))))
    (return (get self.STRING_ARRAY i))))

; from org.allbinary.AndroidUtil import AndroidUtil
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _SmallIntegerSingletonFactory_instance []
  (return (SmallIntegerSingletonFactory)))

(lazy_static SmallIntegerSingletonFactory "instance" _SmallIntegerSingletonFactory_instance)

