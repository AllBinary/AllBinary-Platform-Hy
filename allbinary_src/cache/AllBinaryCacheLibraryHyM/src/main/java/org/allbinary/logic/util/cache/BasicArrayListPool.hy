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
; package org.allbinary.logic.util.cache
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.util.cache.AbstractArrayListPool [AbstractArrayListPool])
(defclass [java_inherited_overloads] BasicArrayListPool [AbstractArrayListPool]
  (defn __init__ [self cacheableInterfaceFactoryInterface]
    (. (super) (__init__ cacheableInterfaceFactoryInterface))
    None)
  (defn clear [self]
    (self.buffers.clear)
    None)
  (defn remove [self key]
    (setv size (self.buffers.size))
    (if (> size 0)
      (return (self.buffers.removeAt (- size 1)))
      (return (self.cacheableInterfaceFactoryInterface.getInstance key)))
    None)
  (defn addAll [self usedList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv index (usedList.size))
    (while (>= (setx index (- index 1)) 0)
      (setv anyType (get usedList.objectArray index))
      (self.add anyType))
    (usedList.clear)
    None)
  (defn releaseUsedBackToPool [self usedList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv index (usedList.size))
    (while (>= (setx index (- index 1)) 0)
      (setv list_ (get usedList.objectArray index))
      (when (= (list_.size) 0)
        (usedList.removeAt index)
        (self.add list_)))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList

