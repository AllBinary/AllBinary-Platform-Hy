; Generated Code Do Not Modify
; package org.allbinary.game
(import __future__ [annotations])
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
  (defn init [self total]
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
    (return (- self.total self.currentDestroyIndex))))

(defn _BasicGameInfoFactory_SINGLETON []
  (return (BasicGameInfoFactory)))

(lazy_static BasicGameInfoFactory "SINGLETON" _BasicGameInfoFactory_SINGLETON)

