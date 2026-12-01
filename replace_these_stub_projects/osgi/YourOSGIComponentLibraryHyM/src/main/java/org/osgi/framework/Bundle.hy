; Generated Code Do Not Modify
; package org.osgi.framework
; Java interface
(import __future__ [annotations])
(defclass Bundle []
  (defn getSymbolicName [self]
    (raise (NotImplementedError)))
  (defn start_j0 [self]
    (raise (NotImplementedError)))
  (defn start_j1 [self options]
    (raise (NotImplementedError)))
  (defn start [self #* args]
    (setv implementation (__class__.__dict__.get (+ "start_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (start #* args)))))


