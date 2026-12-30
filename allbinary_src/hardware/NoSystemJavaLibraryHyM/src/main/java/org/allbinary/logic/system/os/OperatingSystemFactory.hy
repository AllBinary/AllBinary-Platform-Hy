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
; package org.allbinary.logic.system.os
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass OperatingSystemFactory []
  (setv #^ OperatingSystemFactory instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.lockObject (object))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.genericOperatingSystem NoOperatingSystem.NO_OPERATING_SYSTEM)
    None)
  (defn [staticmethod] getInstance []
    (return OperatingSystemFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getOperatingSystemInstance [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (with [(java_monitor self.lockObject)]
      (setv commonStrings (CommonStrings.getInstance))
      (try
        (setv osString (str (. (StringMaker) (append "OperatingSystem Info: ") (append (str self.genericOperatingSystem)))))
        (print (if (is-not osString None) osString "null"))
        (self.logUtil.putF osString self commonStrings.GET_INSTANCE)
        (except [e Exception]
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e)))
      (return self.genericOperatingSystem))
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(import org.allbinary.logic.system.os.NoOperatingSystem [NoOperatingSystem])
(defn _OperatingSystemFactory_instance []
  (return (OperatingSystemFactory)))

(lazy_static OperatingSystemFactory "instance" _OperatingSystemFactory_instance)

