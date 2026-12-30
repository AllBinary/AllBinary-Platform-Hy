; Generated Code Do Not Modify
; package org.allbinary.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicGameInfoFactory []
  (setv #^ BasicGameInfoFactory SINGLETON None)
  (defn _init_fields [self]
    (when (not-in "currentReleaseIndex" (vars self))
      (setv self.currentReleaseIndex 0))
    (when (not-in "currentDestroyIndex" (vars self))
      (setv self.currentDestroyIndex 0))
    (when (not-in "total" (vars self))
      (setv self.total 0))
    None)
  (defn [staticmethod] getInstance []
    (return BasicGameInfoFactory.SINGLETON))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self #^ int total]
    (setv self.currentReleaseIndex 0)
    (setv self.currentDestroyIndex 0)
    (setv self.total total)
    None)
  (defn isPeaked [self]
    (if (>= self.currentDestroyIndex self.total)
      (return True)
      (return False))
    None)
  (defn howManyLeft [self]
    (return (if (and (<= (setx _jw (- self.total self.currentDestroyIndex)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))

(defn _BasicGameInfoFactory_SINGLETON []
  (return (BasicGameInfoFactory)))

(lazy_static BasicGameInfoFactory "SINGLETON" _BasicGameInfoFactory_SINGLETON)

