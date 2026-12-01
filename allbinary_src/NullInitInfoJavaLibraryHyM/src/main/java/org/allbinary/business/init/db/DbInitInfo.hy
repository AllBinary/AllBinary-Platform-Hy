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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import org.allbinary.business.init.db.DbConnectionInfo [DbConnectionInfo])
;import org.allbinary.logic.communication.log.config.type.LogConfigTypes;
(defclass [java_inherited_overloads] DbInitInfo [DbConnectionInfo]
  (setv _lock (threading.RLock))
  (defn __init__ [self initFileName read]
    (. (super) (__init__))
    None)
  (defn getUrl [self]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv url (java_super_call (super) "getUrl"))
    (PreLogUtil.put (+ "Url: " url) self "getUrl")
    (return url))
  (defn write [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_write_unlocked") (__get__ self __class__)))))
    None)
  (defn _write_unlocked [self]
    None)
  (defn load [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_load_unlocked") (__get__ self __class__)))))
    None)
  (defn _load_unlocked [self]
    None)
  (defn setHasRead [self value]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setHasRead_unlocked") (__get__ self __class__)) value)))
    None)
  (defn _setHasRead_unlocked [self value]
    None))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil

