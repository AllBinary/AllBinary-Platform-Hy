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
; package org.allbinary.game.identification
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GroupFactory []
  (setv #^ GroupFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.NULL_GROUP_ARRAY (* [None] 0))
    (setv self.list_ (BasicArrayListD))
    (setv self.index 0)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GroupFactory.instance))
  (defn getNextGroup [self]
    (setv group (get self.list_.objectArray self.index))
    (setv self.index (if (!= self.index 2147483647) (+ self.index 1) (- 2147483648)))
    (return group))
  (defn getNextGroupByName [self #^ str name]
    (setv group (self.getNextGroup))
    (group.setName name)
    (return group))
  (defn init [self #^ int groups #^ (get list str) nameArray]
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv stringMaker (StringMaker))
    (setv stringUtil (StringUtil.getInstance))
    (setv TEAM "Team ")
    (self.list_.clear)
    (setv self.index 0)
    (setv size (self.list_.size))
    (setv name None)
    (while (< size groups)
      (setv name stringUtil.EMPTY_STRING)
      (if (< size (len nameArray))
        (setv name (get nameArray size))
        (do
          (stringMaker.delete 0 (stringMaker.length))
          (setv name (str (. (stringMaker.append TEAM) (appendint size))))))
      (self.list_.add (Group name (- (% (+ (int (+ size 3)) 32768) 65536) 32768)))
      (setv size (if (!= size 2147483647) (+ size 1) (- 2147483648))))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _GroupFactory_instance []
  (return (GroupFactory)))

(lazy_static GroupFactory "instance" _GroupFactory_instance)

