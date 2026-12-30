; Generated Code Do Not Modify
; package org.osgi.framework
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass Bundle []
  (defn getSymbolicName [self]
    (raise (NotImplementedError)))
  (defn start_j0 [self]
    (raise (NotImplementedError)))
  (defn start_j1 [self #^ int options]
    (raise (NotImplementedError)))
  (defn start [self #* args]
    (setv implementation (__class__.__dict__.get (+ "start_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (start #* args)))))


