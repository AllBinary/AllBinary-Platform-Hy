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
; package org.allbinary.media.graphics.geography.pathfinding
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PathCacheFactory []
  (setv #^ PathCacheFactory pathFactory None)
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PathCacheFactory.pathFactory))
  (defn getSize [self]
    (return (self.hashtable.size)))
  (defn add [self #^ int pathId #^ BasicArrayList list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.hashtable.put pathId list_)
    None)
  (defn remove [self #^ int pathId]
    (self.hashtable.remove pathId)
    None)
  (defn removeAll [self]
    (self.hashtable.clear)
    (when (> (self.hashtable.size) 0)
      (raise (Exception "Did not clear")))
    None)
  (defn getOrCreate [self #^ int pathIdInteger]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv listCanBeNull (self.hashtable.get pathIdInteger))
    (when (is listCanBeNull None)
      (setv listCanBeNull (self.basicArrayListUtil.getImmutableInstance)))
    (return listCanBeNull)))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil
(defn _PathCacheFactory_pathFactory []
  (return (PathCacheFactory)))

(lazy_static PathCacheFactory "pathFactory" _PathCacheFactory_pathFactory)

