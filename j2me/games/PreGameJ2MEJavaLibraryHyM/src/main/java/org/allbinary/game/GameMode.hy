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
; package org.allbinary.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GameMode []
  (setv #^ GameMode NONE None)
  (setv #^ GameMode SERVER None)
  (setv #^ GameMode CLIENT None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.name (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self #^ str name]
    (__class__._init_fields self)
    (self.setName name)
    None)
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn getName [self]
    (return self.name))
  (defn toString [self]
    (return (self.getName)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _GameMode_NONE []
  (import org.allbinary.logic.string.StringUtil [StringUtil])
  (return (GameMode (. (StringUtil.getInstance) NULL_STRING))))

(lazy_static GameMode "NONE" _GameMode_NONE)
(defn _GameMode_SERVER []
  (return (GameMode "Server")))

(lazy_static GameMode "SERVER" _GameMode_SERVER)
(defn _GameMode_CLIENT []
  (return (GameMode "Client")))

(lazy_static GameMode "CLIENT" _GameMode_CLIENT)

