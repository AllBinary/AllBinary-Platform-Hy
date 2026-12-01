; Generated Code Do Not Modify
; package org.allbinary.animation
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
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
  (defn toFixed_j1_1 [self val]
    (return (int (* val 65536.0))))
  (defn toFixed_j1_2 [self val]
    (return (int (* val 65536.0))))
  (defn toFixed [self #* args]
    (when (and (= (len args) 1) True (isinstance (get args 0) #(int float)) (not (isinstance (get args 0) bool)))
      (return ((. (get __class__.__dict__ "toFixed_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "toFixed_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "toFixed_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (toFixed #* args))))
  (defn mul [self a b]
    (return (>> (int (* a b)) (& (int 16) 63))))
  (defn div [self a b]
    (return (int (/ (<< a 16) b))))
  (defn toInt [self fixed]
    (return (>> (int fixed) (& (int 16) 31)))))

(defn _FixedPoint_instance []
  (return (FixedPoint)))

(lazy_static FixedPoint "instance" _FixedPoint_instance)

