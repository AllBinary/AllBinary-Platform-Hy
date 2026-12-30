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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.cache.IndexedBasicArrayListCache [IndexedBasicArrayListCache])
(defclass [java_inherited_overloads] KeylessBasicArrayListCache [IndexedBasicArrayListCache]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "basicArrayListUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListUtil [BasicArrayListUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.basicArrayListUtil (BasicArrayListUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn get [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (when (>= self.index (self.list_.size))
        (self.addDefault))
      (setv list_ (self.getAt (or (setattr self "index" (if (< (setx _jo0 self.index) 1073741823) (+ _jo0 1) (if (!= _jo0 2147483647) (+ _jo0 1) (- 2147483648)))) _jo0)))
      (return list_)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.GET e)
        (return (self.basicArrayListUtil.getImmutableInstance))))
    None)
  (defn clear [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (java_super_call (super) "clear")
    (setv basicArrayList None)
    (for [index (range (if (and (<= (setx _jw (- (self.list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv basicArrayList (get self.list_.objectArray index))
      (basicArrayList.clear))
    None)
  (defn log [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "S: ")
    (stringBuffer.appendint (self.list_.size))
    (setv S_LABEL " s: ")
    (setv basicArrayList None)
    (for [index (range (if (and (<= (setx _jw (- (self.list_.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (stringBuffer.append S_LABEL)
      (setv basicArrayList (get self.list_.objectArray index))
      (stringBuffer.appendint (basicArrayList.size)))
    (return (str stringBuffer))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListUtil import BasicArrayListUtil

