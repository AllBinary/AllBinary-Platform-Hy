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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.globals.UrlGlobalsInterface [UrlGlobalsInterface])
;implements
(defclass [java_inherited_overloads] AppUrlGlobals [UrlGlobalsInterface]
  (setv #^ AppUrlGlobals NULL_APP_URL_GLOBALS None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "path" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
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
  (defn setWebappPath [self path]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_setWebappPath_unlocked") (__get__ self __class__)) path)))
    None)
  (defn _setWebappPath_unlocked [self path]
    (setv self.path path)
    (when (not (or (self.path.endswith "\\") (self.path.endswith "/")))
      (setv self.path (+ self.path "\\")))
    None)
  (defn getTestHtmlPath [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn getMainPath [self]
    (return self.path)))

; from org.allbinary.logic.string.StringUtil import StringUtil
(defn _AppUrlGlobals_NULL_APP_URL_GLOBALS []
  (return (AppUrlGlobals)))

(lazy_static AppUrlGlobals "NULL_APP_URL_GLOBALS" _AppUrlGlobals_NULL_APP_URL_GLOBALS)

