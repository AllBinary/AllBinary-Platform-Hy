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
; package org.allbinary.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.canvas.AndroidGameStatistics [AndroidGameStatistics])
;ActualPlatform
(defclass [java_inherited_overloads] GameStatisticsFactory [AndroidGameStatistics]
  (setv #^ AndroidGameStatistics SINGLETON None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "stringBuffer" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv self.stringBuffer (StringMaker))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameStatisticsFactory.SINGLETON))
  (defn add [self #^ str string]
    (when (> (self.stringBuffer.length) 12000)
      (self.stringBuffer.delete 0 (self.stringBuffer.length))
      (self.stringBuffer.append "Old Stats Cleared"))
    (self.stringBuffer.append string)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (return (str (. (StringMaker) (append (java_super_call (super) "toString")) (append (str self.stringBuffer))))))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _GameStatisticsFactory_SINGLETON []
  (return (GameStatisticsFactory)))

(lazy_static GameStatisticsFactory "SINGLETON" _GameStatisticsFactory_SINGLETON)

