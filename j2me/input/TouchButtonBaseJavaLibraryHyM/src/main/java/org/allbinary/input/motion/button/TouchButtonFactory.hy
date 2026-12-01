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
; package org.allbinary.input.motion.button
(import __future__ [annotations])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TouchButtonFactory []
  (setv #^ TouchButtonFactory SINGLETON None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.LIST (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
    (setv self.list_ self.LIST)
    (setv self.savedList self.LIST)
    (setv self.saved False)
    None)
  (defn [staticmethod] getInstance []
    (return TouchButtonFactory.SINGLETON))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn defaultList [self]
    (setv self.list_ self.LIST)
    (self.toggle False self.LIST)
    None)
  (defn toggle [self save list_]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_toggle_unlocked") (__get__ self __class__)) save list_)))
    None)
  (defn _toggle_unlocked [self save list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (if (!= list_ (. (BasicArrayListUtil.getInstance) (getImmutableInstance)))
      (do
        (setv self.savedList list_)
        (when (not self.saved)
          (setv self.list_ self.savedList)))
      (if save
        (if (not self.saved)
          (do
            (setv self.saved True)
            (setv self.savedList self.list_)
            (setv self.list_ self.LIST))
          None)
        (do
          (setv self.list_ self.savedList)
          (setv self.saved False))))
    None)
  (defn setList [self list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (when (is list_ None)
      (raise (Exception "Null List")))
    (setv self.list_ list_)
    None)
  (defn getList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.list_)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _TouchButtonFactory_SINGLETON []
  (return (TouchButtonFactory)))

(lazy_static TouchButtonFactory "SINGLETON" _TouchButtonFactory_SINGLETON)

