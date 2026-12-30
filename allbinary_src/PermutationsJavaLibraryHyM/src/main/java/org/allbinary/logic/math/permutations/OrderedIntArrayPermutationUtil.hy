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
; package org.allbinary.logic.math.permutations
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OrderedIntArrayPermutationUtil []
  (setv #^ OrderedIntArrayPermutationUtil instance None)
  (defn _init_fields [self]
    (setv self.TOTAL_ITERATIONS_TABLE "Total Iterations: ")
    (setv self.FINISHED "\nFINISHED")
    None)
  (defn [staticmethod] getInstance []
    (return OrderedIntArrayPermutationUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getNext [self #^ (get list int) data]
    (setv length (len data))
    (setv i (if (and (<= (setx _jw (- length 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (while (>= (get data (- i 1)) (get data i))
      (setv i (if (and (<= (setx _jw (- i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv j length)
    (while (<= (get data (- j 1)) (get data (- i 1)))
      (setv j (if (and (<= (setx _jw (- j 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (self.swap data (if (and (<= (setx _jw (- i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- j 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv i (if (!= i 2147483647) (+ i 1) (- 2147483648)))
    (setv j length)
    (while (< i j)
      (self.swap data (if (and (<= (setx _jw (- i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- j 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv i (if (!= i 2147483647) (+ i 1) (- 2147483648)))
      (setv j (if (!= j (- 2147483648)) (- j 1) 2147483647)))
    None)
  (defn swap [self #^ (get list int) data #^ int a #^ int b]
    (setv temp (get data a))
    (setv (get data a) (get data b))
    (setv (get data b) temp)
    None)
  (defn factorial [self #^ int dataLength]
    (setv temp 1)
    (when (> dataLength 1)
      (for [i (range 1 (+ dataLength 1))]
        (setv temp (if (and (<= (setx _jw (* temp i)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))))
    (return temp))
  (defn generate [self #^ (get list int) data #^ Visitor visitor]
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (setv iterations (self.factorial (len data)))
    (print (if (is-not self.TOTAL_ITERATIONS_TABLE None) self.TOTAL_ITERATIONS_TABLE "null") :end "")
    (print (str iterations))
    (for [count (range 0 (if (and (<= (setx _jw (- iterations 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)))]
      (self.getNext data)
      (visitor.visit self))
    (print (if (is-not self.FINISHED None) self.FINISHED "null"))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.logic.math.permutations.IntPermutationVisitor [IntPermutationVisitor])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv TOTAL 3)
    (setv data (* [0] TOTAL))
    (for [i (range 0 TOTAL)]
      (setv (get data i) i))
    (setv permutationVisitor (IntPermutationVisitor data))
    (setv ORIGINAL_DATA_LABEL "Original Data: ")
    (print (if (is-not ORIGINAL_DATA_LABEL None) ORIGINAL_DATA_LABEL "null") :end "")
    (permutationVisitor.print_ data (StringMaker))
    (. (OrderedIntArrayPermutationUtil.getInstance) (generate data permutationVisitor))
    None))

; from org.allbinary.logic.util.visitor.Visitor import Visitor
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _OrderedIntArrayPermutationUtil_instance []
  (return (OrderedIntArrayPermutationUtil)))

(lazy_static OrderedIntArrayPermutationUtil "instance" _OrderedIntArrayPermutationUtil_instance)

