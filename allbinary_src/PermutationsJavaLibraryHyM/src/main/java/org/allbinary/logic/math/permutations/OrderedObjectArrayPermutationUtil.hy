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
(defclass OrderedObjectArrayPermutationUtil []
  (setv #^ OrderedObjectArrayPermutationUtil instance None)
  (defn _init_fields [self]
    (setv self.TOTAL_ITERATIONS_TABLE "Total Iterations: ")
    (setv self.FINISHED "\nFINISHED")
    None)
  (defn [staticmethod] getInstance []
    (return OrderedObjectArrayPermutationUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getNext [self #^ (get list object) data]
    (import org.allbinary.TsUtil [TsUtil])
    (setv length (len data))
    (setv i (if (and (<= (setx _jw (- length 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv tsUtil (TsUtil.getInstance))
    (while (>= (tsUtil.hashCode (get data (- i 1))) (tsUtil.hashCode (get data i)))
      (setv i (if (and (<= (setx _jw (- i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv j length)
    (while (<= (tsUtil.hashCode (get data (- j 1))) (tsUtil.hashCode (get data (- i 1))))
      (setv j (if (and (<= (setx _jw (- j 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (self.swap data (if (and (<= (setx _jw (- i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- j 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv i (if (!= i 2147483647) (+ i 1) (- 2147483648)))
    (setv j length)
    (while (< i j)
      (self.swap data (if (and (<= (setx _jw (- i 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- j 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (setv i (if (!= i 2147483647) (+ i 1) (- 2147483648)))
      (setv j (if (!= j (- 2147483648)) (- j 1) 2147483647)))
    None)
  (defn swap [self #^ (get list object) data #^ int a #^ int b]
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
  (defn generate [self #^ (get list object) data #^ Visitor visitor]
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
    (import org.allbinary.logic.math.permutations.ComparableObject [ComparableObject])
    (import org.allbinary.logic.math.permutations.ObjectPermutationVisitor [ObjectPermutationVisitor])
    (setv TOTAL 7)
    (setv data (* [None] TOTAL))
    (for [i (range 0 TOTAL)]
      (setv (get data i) (ComparableObject)))
    (Arrays.sort data)
    (setv permutationVisitor (ObjectPermutationVisitor data))
    (setv ORIGINAL_DATA_LABEL "Original Data: ")
    (print (if (is-not ORIGINAL_DATA_LABEL None) ORIGINAL_DATA_LABEL "null") :end "")
    (permutationVisitor.visit data)
    (. (OrderedObjectArrayPermutationUtil.getInstance) (generate data permutationVisitor))
    None))

; from java.util.Arrays import Arrays
; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.util.visitor.Visitor import Visitor
(defn _OrderedObjectArrayPermutationUtil_instance []
  (return (OrderedObjectArrayPermutationUtil)))

(lazy_static OrderedObjectArrayPermutationUtil "instance" _OrderedObjectArrayPermutationUtil_instance)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.util.Arrays [Arrays])

