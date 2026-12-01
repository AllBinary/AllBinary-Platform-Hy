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
  (defn getNext [self data]
    (import org.allbinary.TsUtil [TsUtil])
    (setv length (len data))
    (setv i (- length 1))
    (setv tsUtil (TsUtil.getInstance))
    (while (>= (tsUtil.hashCode (get data (- i 1))) (tsUtil.hashCode (get data i)))
      (setv i (- i 1)))
    (setv j length)
    (while (<= (tsUtil.hashCode (get data (- j 1))) (tsUtil.hashCode (get data (- i 1))))
      (setv j (- j 1)))
    (self.swap data (- i 1) (- j 1))
    (+= i 1)
    (setv j length)
    (while (< i j)
      (self.swap data (- i 1) (- j 1))
      (+= i 1)
      (-= j 1))
    None)
  (defn swap [self data a b]
    (setv temp (get data a))
    (setv (get data a) (get data b))
    (setv (get data b) temp)
    None)
  (defn factorial [self dataLength]
    (setv temp 1)
    (when (> dataLength 1)
      (for [i (range 1 (+ dataLength 1))]
        (*= temp i)))
    (return temp))
  (defn generate [self data visitor]
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (setv iterations (self.factorial (len data)))
    (print self.TOTAL_ITERATIONS_TABLE :end "")
    (print iterations)
    (for [count (range 0 (- iterations 1))]
      (self.getNext data)
      (visitor.visit self))
    (print self.FINISHED)
    None)
  (defn [staticmethod] main [args]
    (import org.allbinary.logic.math.permutations.ComparableObject [ComparableObject])
    (import org.allbinary.logic.math.permutations.ObjectPermutationVisitor [ObjectPermutationVisitor])
    (setv TOTAL 7)
    (setv data (* [None] TOTAL))
    (for [i (range 0 TOTAL)]
      (setv (get data i) (ComparableObject)))
    (Arrays.sort data)
    (setv permutationVisitor (ObjectPermutationVisitor data))
    (setv ORIGINAL_DATA_LABEL "Original Data: ")
    (print ORIGINAL_DATA_LABEL :end "")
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

