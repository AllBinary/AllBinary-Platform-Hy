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
; package org.allbinary.game.rand
(import __future__ [annotations])
(import random)
(import time)
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [lazy_static])
;Do not use in client code for money related things.
(defclass MyRandomFactory []
  (setv #^ MyRandomFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.MathUtil [MathUtil])
    (setv self.mathUtil (MathUtil.getInstance))
    (when (not-in "rand" (vars self))
      (setv self.rand None))
    None)
  (defn [staticmethod] getInstance []
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return MyRandomFactory.instance))
  (defn __init__ [self]
    (import jsinterop.annotations.JsConstructor [JsConstructor])
    (__class__._init_fields self)
    (setv self.rand (random.Random (int (* (time.time) 1000))))
    None)
  (defn setSeed [self seed]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv self.rand (random.Random seed))
    None)
  (defn getNextInt [self range]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv div (+ (java_divide 2147483647 range) 1))
    (return (int (java_divide (self.rand.randint (- 2147483648) 2147483647) div))))
  (defn getAbsoluteNextInt [self range]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (return (self.mathUtil.abs (self.getNextInt range))))
  (defn getAbsoluteNextIntAllowZero [self range]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (if (= range 0)
      (return 0)
      (return (self.mathUtil.abs (self.getNextInt range))))
    None)
  (defn shuffle [self intArray]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.shuffleTotal intArray (* (len intArray) 7))
    None)
  (defn shuffleTotal [self intArray shuffleTotal]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv size (len intArray))
    (setv randomIndex 0)
    (setv randomIndex2 0)
    (setv value 0)
    (for [index (range 0 shuffleTotal)]
      (setv randomIndex (self.getAbsoluteNextIntAllowZero size))
      (setv randomIndex2 (self.getAbsoluteNextIntAllowZero size))
      (setv value (get intArray randomIndex))
      (setv (get intArray randomIndex) (get intArray randomIndex2))
      (setv (get intArray randomIndex2) value))
    None)
  (defn shuffle2 [self intArray intArray2]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (self.shuffle2Total intArray intArray2 (* (len intArray) 7))
    None)
  (defn shuffle2Total [self intArray intArray2 shuffleTotal]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (setv size (len intArray))
    (setv randomIndex 0)
    (setv randomIndex2 0)
    (setv value 0)
    (setv value2 0)
    (for [index (range 0 shuffleTotal)]
      (setv randomIndex (self.getAbsoluteNextIntAllowZero size))
      (setv randomIndex2 (self.getAbsoluteNextIntAllowZero size))
      (setv value (get intArray randomIndex))
      (setv value2 (get intArray2 randomIndex))
      (setv (get intArray randomIndex) (get intArray randomIndex2))
      (setv (get intArray randomIndex2) value)
      (setv (get intArray2 randomIndex) (get intArray2 randomIndex2))
      (setv (get intArray2 randomIndex2) value2))
    None)
  (defn [staticmethod] main [args]
    (import jsinterop.annotations.JsMethod [JsMethod])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv randomFactory (MyRandomFactory.getInstance))
    (setv stringBuilder (StringMaker))
    (setv commonSeps (CommonSeps.getInstance))
    (setv size2 100)
    (for [index (range 0 size2)]
      (. (stringBuilder.appendint (int (randomFactory.getAbsoluteNextInt 3))) (append commonSeps.COMMA)))
    (print (str stringBuilder))
    (stringBuilder.delete 0 (stringBuilder.length))
    (setv intArray (* [0] 52))
    (setv intArray2 (* [0] 52))
    (setv size (len intArray))
    (for [index (range 0 size)]
      (setv (get intArray index) index)
      (setv (get intArray2 index) index))
    (randomFactory.shuffle2 intArray intArray2)
    (for [index (range 0 size)]
      (. (stringBuilder.appendint (get intArray index)) (append commonSeps.COMMA)))
    (print (str stringBuilder))
    (stringBuilder.delete 0 (stringBuilder.length))
    (for [index (range 0 size)]
      (. (stringBuilder.appendint (get intArray2 index)) (append commonSeps.COMMA)))
    (print (str stringBuilder))
    (setv found False)
    (for [index (range 0 size)]
      (setv found False)
      (for [index2 (range 0 size)]
        (when (= (get intArray index2) index)
          (setv found True)))
      (when (not found)
        (raise (RuntimeError))))
    None))

; from java.util.Random import Random
; from jsinterop.annotations.JsType import JsType
; from jsinterop.annotations.JsMethod import JsMethod
; from jsinterop.annotations.JsConstructor import JsConstructor
; from org.allbinary.logic.math.MathUtil import MathUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _MyRandomFactory_instance []
  (return (MyRandomFactory)))

(lazy_static MyRandomFactory "instance" _MyRandomFactory_instance)

