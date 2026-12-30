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
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicArrayListUtil []
  (setv #^ BasicArrayListUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.rand.MyRandomFactory [MyRandomFactory])
    (setv self.NULL_ARRAY_OF_ARRAY (lfor _ (range 0) (* [None] 0)))
    (setv self.myRandomFactory (MyRandomFactory.getInstance))
    (setv self.immutableInstance (ImmutableBasicArrayList "Immutable" 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return BasicArrayListUtil.instance))
  (defn getRandom [self #^ BasicArrayList list_]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv i_random (self.getRandomIndex list_))
    (return (get list_.objectArray i_random)))
  (defn getRandomIndex [self #^ BasicArrayList list_]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (self.myRandomFactory.getAbsoluteNextInt (list_.size))))
  (defn reverse [self #^ BasicArrayList list_]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv lastMinusOneIndex (if (and (<= (setx _jw (- (list_.size) 2)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv temp None)
    (setv size (java_idiv lastMinusOneIndex 2))
    (setv secondSwapIndex 0)
    (for [index (range 0 (+ size 1))]
      (setv secondSwapIndex (if (and (<= (setx _jw (- lastMinusOneIndex index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv temp (list_.removeAt index))
      (list_.addAt index (list_.removeAt secondSwapIndex))
      (list_.addAt (if (and (<= (setx _jw (+ secondSwapIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) temp))
    None)
  (defn log [self #^ BasicArrayList list_]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv S_LABEL " s: ")
    (setv size (list_.size))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (CommonLabels.getInstance) TOTAL_LABEL))
    (stringBuffer.appendint size)
    (for [index (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv usedList (get list_.objectArray index))
      (stringBuffer.append S_LABEL)
      (stringBuffer.appendint (usedList.size)))
    (return (str stringBuffer)))
  (defn getImmutableInstance [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.immutableInstance))
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv commonPhoneStrings (CommonPhoneStrings.getInstance))
    (setv list_ (BasicArrayListD))
    (list_.add commonPhoneStrings.ONE)
    (list_.add commonPhoneStrings.TWO)
    (list_.add commonPhoneStrings.THREE)
    (list_.add commonPhoneStrings.FOUR)
    (list_.add commonPhoneStrings.FIVE)
    (list_.add commonPhoneStrings.SIX)
    (list_.add commonPhoneStrings.SEVEN)
    (list_.add commonPhoneStrings.EIGHT)
    (list_.add commonPhoneStrings.NINE)
    (. (BasicArrayListUtil.getInstance) (reverse list_))
    (print (if (is-not (setx _js (str list_)) None) _js "null"))
    None))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.game.rand.MyRandomFactory import MyRandomFactory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsProperty import JsProperty
(import org.allbinary.util.ImmutableBasicArrayList [ImmutableBasicArrayList])
(defn _BasicArrayListUtil_instance []
  (return (BasicArrayListUtil)))

(lazy_static BasicArrayListUtil "instance" _BasicArrayListUtil_instance)

