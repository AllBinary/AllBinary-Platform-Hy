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
; package org.allbinary.logic.util.queue
(import __future__ [annotations])
(import threading)
(defclass BasicQueue []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.queueVector (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn offer [self anyType]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_offer_unlocked") (__get__ self __class__)) anyType)))
    None)
  (defn _offer_unlocked [self anyType]
    (self.queueVector.add anyType)
    (return True))
  (defn remove [self anyType]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_remove_unlocked") (__get__ self __class__)) anyType)))
    None)
  (defn _remove_unlocked [self anyType]
    (self.queueVector.remove anyType)
    None)
  (defn removeLast [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeLast_unlocked") (__get__ self __class__)))))
    None)
  (defn _removeLast_unlocked [self]
    (setv anyType (self.queueVector.get (- (self.queueVector.size) 1)))
    (self.queueVector.remove anyType)
    (return anyType)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

