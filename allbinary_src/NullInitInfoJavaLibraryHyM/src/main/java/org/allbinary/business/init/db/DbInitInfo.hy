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
; package org.allbinary.business.init.db
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
;import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
(defclass [java_inherited_overloads] DbInitInfo [DbConnectionInfo]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    None)
  (defn _init_fields [self]
    (setv self.lockObject (object))
    None)
  (defn __init__ [self #^ str initFileName #^ bool read]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn getUrl [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv url (java_super_call (super) "getUrl"))
    (PreLogUtil.put (+ "Url: " (if (is-not url None) url "null")) self "getUrl")
    (return url))
  (defn write [self]
    (with [(java_monitor self.lockObject)]
      None)
    None)
  (defn load [self]
    (with [(java_monitor self.lockObject)]
      None)
    None)
  (defn setHasRead [self #^ bool value]
    (with [(java_monitor self.lockObject)]
      None)
    None))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil

