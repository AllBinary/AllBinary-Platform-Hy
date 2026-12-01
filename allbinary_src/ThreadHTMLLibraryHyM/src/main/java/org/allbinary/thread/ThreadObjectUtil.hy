; Generated Code Do Not Modify
; package org.allbinary.thread
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass ThreadObjectUtil []
  (setv #^ ThreadObjectUtil instance None)
  (defn _init_fields [self]
    (setv self.NULL_PRIORITY_RUNNABLE (NullPriorityRunnable))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return ThreadObjectUtil.instance))
  (defn notifyObject [self anyType]
    None)
  (defn waitObject [self anyType]
    None)
  (defn waitObjectFor [self anyType delay]
    None)
  (defn processThread [self runnable]
    (runnable.run)
    None))

(import org.allbinary.thread.NullPriorityRunnable [NullPriorityRunnable])
(defn _ThreadObjectUtil_instance []
  (return (ThreadObjectUtil)))

(lazy_static ThreadObjectUtil "instance" _ThreadObjectUtil_instance)

