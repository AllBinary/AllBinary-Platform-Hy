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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.cache.AbstractArrayListPool [AbstractArrayListPool])
(defclass [java_inherited_overloads] BasicArrayListPool [AbstractArrayListPool]
  (defn __init__ [self #^ CacheableInterfaceFactoryInterface cacheableInterfaceFactoryInterface]
    (. (super) (__init__ cacheableInterfaceFactoryInterface))
    None)
  (defn clear [self]
    (self.buffers.clear)
    None)
  (defn remove [self #^ object key]
    (setv size (self.buffers.size))
    (if (> size 0)
      (return (self.buffers.removeAt (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (return (self.cacheableInterfaceFactoryInterface.getInstance key)))
    None)
  (defn addAll [self #^ BasicArrayList usedList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv index (usedList.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv anyType (get usedList.objectArray index))
      (self.add anyType))
    (usedList.clear)
    None)
  (defn releaseUsedBackToPool [self #^ BasicArrayList usedList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv index (usedList.size))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv list_ (get usedList.objectArray index))
      (when (= (list_.size) 0)
        (usedList.removeAt index)
        (self.add list_)))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList

