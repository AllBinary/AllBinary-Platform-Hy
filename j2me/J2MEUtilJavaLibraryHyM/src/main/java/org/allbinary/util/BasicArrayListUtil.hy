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
  (defn getRandom [self list_]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv i_random (self.getRandomIndex list_))
    (return (get list_.objectArray i_random)))
  (defn getRandomIndex [self list_]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (self.myRandomFactory.getAbsoluteNextInt (list_.size))))
  (defn reverse [self list_]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv lastMinusOneIndex (- (list_.size) 2))
    (setv temp None)
    (setv size (int (/ lastMinusOneIndex 2)))
    (setv secondSwapIndex 0)
    (for [index (range 0 (+ size 1))]
      (setv secondSwapIndex (- lastMinusOneIndex index))
      (setv temp (list_.removeAt index))
      (list_.addAt index (list_.removeAt secondSwapIndex))
      (list_.addAt (+ secondSwapIndex 1) temp))
    None)
  (defn log [self list_]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv S_LABEL " s: ")
    (setv size (list_.size))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (CommonLabels.getInstance) TOTAL_LABEL))
    (stringBuffer.appendint size)
    (for [index (range (- size 1) (- 0 1) (- 1))]
      (setv usedList (get list_.objectArray index))
      (stringBuffer.append S_LABEL)
      (stringBuffer.appendint (usedList.size)))
    (return (str stringBuffer)))
  (defn getImmutableInstance [self]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return self.immutableInstance))
  (defn [staticmethod] main [args]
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
    (print (str list_))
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

