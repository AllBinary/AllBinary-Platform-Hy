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
; package org.allbinary.globals
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.globals.UrlGlobalsInterface [UrlGlobalsInterface])
;implements
(defclass [java_inherited_overloads] AppUrlGlobals [UrlGlobalsInterface]
  (setv #^ AppUrlGlobals NULL_APP_URL_GLOBALS None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "path" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.path (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn isTestingMode [self]
    (return False))
  (defn getWebappPath [self]
    (return self.path))
  (defn setWebappPath [self #^ str path]
    (with [(java_monitor self.lockObject)]
      (setv self.path path)
      (when (not (or (self.path.endswith "\\") (self.path.endswith "/")))
        (setv self.path (+ (if (is-not self.path None) self.path "null") "\\"))))
    None)
  (defn getTestHtmlPath [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn getMainPath [self]
    (return self.path)))

; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.thread.SynchObject import SynchObject
(defn _AppUrlGlobals_NULL_APP_URL_GLOBALS []
  (return (AppUrlGlobals)))

(lazy_static AppUrlGlobals "NULL_APP_URL_GLOBALS" _AppUrlGlobals_NULL_APP_URL_GLOBALS)

