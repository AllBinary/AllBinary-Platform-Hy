; Generated Code Do Not Modify
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FixedPoint []
  (setv #^ FixedPoint instance None)
  (defn _init_fields [self]
    (setv self.ONE (- (% (+ (<< 1 (& 16 31)) 0x80000000) 0x100000000) 0x80000000))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return FixedPoint.instance))
  (defn toFixed_j1_1 [self #^ float val]
    (return (java_d2i (* val 65536.0))))
  (defn toFixed_j1_2 [self #^ float val]
    (return (java_d2i (* val 65536.0))))
  (defn toFixed [self #* args]
    (when (and (= (len args) 1) True (isinstance (get args 0) #(int float)) (not (isinstance (get args 0) bool)))
      (return ((. (get __class__.__dict__ "toFixed_j1_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "toFixed_j1_1") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "toFixed_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (toFixed #* args))))
  (defn mul [self #^ int a #^ int b]
    (return (if (and (<= (setx _jw (>> (int (if (and (<= (setx _jw (* a b)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000))) (& (int 16) 63))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn div [self #^ int a #^ int b]
    (return (if (and (<= (setx _jw (java_ldiv (if (and (<= (setx _jw (<< a (& 16 63))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x8000000000000000) 0xffffffffffffffff) 0x8000000000000000)) b)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn toInt [self #^ int fixed]
    (return (>> (int fixed) (& (int 16) 31)))))

(defn _FixedPoint_instance []
  (return (FixedPoint)))

(lazy_static FixedPoint "instance" _FixedPoint_instance)

