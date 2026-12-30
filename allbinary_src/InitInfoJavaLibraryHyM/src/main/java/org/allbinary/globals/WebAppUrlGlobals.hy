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
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import org.allbinary.globals.UrlGlobalsInterface [UrlGlobalsInterface])
(defclass [java_inherited_overloads] WebAppUrlGlobals [UrlGlobalsInterface]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "path" None))
    (. (vars self) (setdefault "isWebappPathSet" False))
    None)
  (defn _init_fields [self]
    (setv self.lockObject (object))
    (when (not-in "path" (vars self))
      (setv self.path None))
    (setv self.isWebappPathSet False)
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn isTestingMode [self]
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (return (java_predicate (InitInfo.getInstance) "isTesting")))
  (defn getWebappPath [self]
    (return self.path))
  (defn setWebappPath [self #^ str path]
    (with [(java_monitor self.lockObject)]
      (setv path path)
      (setv self.isWebappPathSet True))
    None)
  (defn getTestHtmlPath [self]
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (return (. (InitInfo.getInstance) (getTestHtmlPath))))
  (defn getMainPath [self]
    (import org.allbinary.business.init.InitInfo [InitInfo])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (setv mainPath (. (InitInfo.getInstance) (getMainPath)))
    (cond
      (not (. (StringValidationUtil.getInstance) (isEmpty mainPath)))
        (return mainPath)
      self.isWebappPathSet
        (return (self.getWebappPath))
      True
        (raise (Exception "Webapp Path is not set")))
    None))

; from org.allbinary.business.init.InitInfo import InitInfo
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil

