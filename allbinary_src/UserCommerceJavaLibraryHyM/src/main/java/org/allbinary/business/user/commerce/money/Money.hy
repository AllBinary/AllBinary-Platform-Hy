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
; package org.allbinary.business.user.commerce.money
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass Money []
  (defn _init_fields [self]
    (when (not-in "units" (vars self))
      (setv self.units None))
    (setv self.DEFAULT_CURRENCY "USD")
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__.__jconstructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn __jconstructor1 [self #* args]
    (cond
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Money")))))
        (__class__._constructor1_1 self #* args)
      (and True (or (is (get args 0) None) (isinstance (get args 0) str)))
        (__class__._constructor1_2 self #* args)
      True
        (__class__._constructor1_3 self #* args))
    None)
  (defn _constructor1_1 [self #^ Money money]
    (__class__._init_fields self)
    (setv self.units (int (money.getUnits)))
    None)
  (defn _constructor0 [self]
    (__class__._init_fields self)
    (setv self.units (int 0))
    None)
  (defn _constructor1_2 [self #^ str usDollarStr]
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (__class__._init_fields self)
    (when (and (is-not usDollarStr None) (. (StringValidationUtil.getInstance) (isNumber usDollarStr)))
      (setv self.units (int (self.convertUsdToUnits usDollarStr))))
    None)
  (defn _constructor1_3 [self #^ long units]
    (__class__._init_fields self)
    (setv self.units (int units))
    None)
  (defn isValid [self]
    (if (and (is-not self.units None) (> (int self.units) 0) (< (int self.units) 9223372036854775807))
      (return True)
      (return False))
    None)
  (defn add_j1_1 [self #^ Money moreMoney]
    ((if (= (. (type self) __name__) "Money") (getattr self "add_j1_2" self.add) self.add) (str moreMoney))
    None)
  (defn add_j1_2 [self #^ str usDollarStr]
    (setv self.units (int (if (and (<= (setx _jw (+ (int self.units) (self.convertUsdToUnits usDollarStr))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000))))
    None)
  (defn add [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Money")))))
      (return ((. (get __class__.__dict__ "add_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "add_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "add_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (add #* args))))
  (defn subtract [self #^ str usDollarStr]
    (setv self.units (int (if (and (<= (setx _jw (- (int self.units) (self.convertUsdToUnits usDollarStr))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000))))
    None)
  (defn multiply_j1_1 [self #^ float multiplier]
    (setv self.units (int (int (float (* (float (int self.units)) (float multiplier))))))
    None)
  (defn multiply_j1_2 [self #^ int multiplier]
    (setv self.units (int (if (and (<= (setx _jw (* (int self.units) multiplier)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000))))
    None)
  (defn multiply [self #* args]
    (when (and (= (len args) 1) True (not (isinstance (get args 0) #(str list int float))))
      (return ((. (get __class__.__dict__ "multiply_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "multiply_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "multiply_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (multiply #* args))))
  (defn convertUnitsTo [self #^ str currency]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv stringBuffer (StringMaker))
    (when (= (java_compare_to currency self.DEFAULT_CURRENCY) 0)
      (setv dollar (java_ldiv (int self.units) 100))
      (setv cents (if (and (<= (setx _jw (- (int self.units) (* dollar 100))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
      (stringBuffer.append (str (int dollar)))
      (stringBuffer.append (. (AbPathData.getInstance) EXTENSION_SEP))
      (when (< cents 10)
        (stringBuffer.append (. (CommonPhoneStrings.getInstance) ZERO)))
      (stringBuffer.append (str (int cents))))
    (return (str stringBuffer)))
  (defn convertUsdToUnits [self #^ str usDollarStr]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv localUnit 0)
    (setv index (usDollarStr.find (. (AbPathData.getInstance) EXTENSION_SEP)))
    (setv stringUtil (StringUtil.getInstance))
    (setv dollarStr stringUtil.EMPTY_STRING)
    (setv centsStr stringUtil.EMPTY_STRING)
    (if (< index 1)
      (do
        (setv dollarStr (java_new_string usDollarStr))
        (setv centsStr "00"))
      (do
        (setv dollarStr (java_new_string (java_substring usDollarStr 0 index)))
        (setv centsStr (java_new_string (java_substring usDollarStr (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))))
    (setv localUnit (int (int (if (and (<= (setx _jw (* (int (int dollarStr)) 100)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))))
    (setv localUnit (if (and (<= (setx _jw (+ localUnit (int (int centsStr)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))
    (return localUnit))
  (defn getUnits [self]
    (return (int self.units)))
  (defn getUnitsLong [self]
    (return self.units))
  (defn toString [self]
    (return (java_new_string (self.convertUnitsTo self.DEFAULT_CURRENCY))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings

