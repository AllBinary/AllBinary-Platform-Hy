; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_equals])
(import gc)
(import threading)
(import java.lang.ClassLoader [ClassLoader])
(import java.lang.JavaRuntimeStatic [lazy_static])
;Android
(defclass TsUtil []
  (setv #^ TsUtil instance None)
  (setv _lock (threading.RLock))
  (defn [staticmethod] getInstance []
    (return TsUtil.instance))
  (defn longBitsToDouble [self bits]
    (return (Double.longBitsToDouble bits)))
  (defn intBitsToFloat [self bits]
    (return (Float.intBitsToFloat bits)))
  (defn hashCode [self anyType]
    (return (hash anyType)))
  (defn waitFor [self any timeoutMillis]
    (setv anyType any)
    (java_wait anyType timeoutMillis)
    None)
  (defn getRecord [self anyType recordId]
    (import javax.microedition.rms.InvalidRecordIDException [InvalidRecordIDException])
    (import javax.microedition.rms.RecordStore [RecordStore])
    (import javax.microedition.rms.RecordStoreException [RecordStoreException])
    (import javax.microedition.rms.RecordStoreNotOpenException [RecordStoreNotOpenException])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (setv recordStore anyType)
    (setv data None)
    (with [(java_monitor self)]
      (setv data (* [0] (recordStore.getRecordSize recordId)))
      (recordStore.getRecord recordId data 0))
    (return (if (< (len data) 1) (. (NullUtil.getInstance) NULL_BYTE_ARRAY) data)))
  (defn compareTo [self a b]
    (return (- (> a b) (< a b))))
  (defn equalIgnoreCase [self a b]
    (return (= (a.lower) (. (str b) (lower)))))
  (defn equalsNotstring [self anyType object2]
    (return (java_equals anyType object2)))
  (defn getClassClassLoader [self anyType]
    (return (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (getSystemClassLoader))))
  (defn toNumberFromChar [self value]
    (return (ord value)))
  (defn toNumber [self value]
    (return value))
  (defn getByteArray [self string]
    (return (list (string.encode))))
  (defn isItemListener [self owner]
    (import javax.microedition.lcdui.Displayable [Displayable])
    (import javax.microedition.lcdui.Form [Form])
    (if (isinstance owner Form)
      (return True)
      (return False))
    None)
  (defn gc [self]
    (gc.collect)
    None))

; from javax.microedition.lcdui.Displayable import Displayable
; from javax.microedition.lcdui.Form import Form
; from javax.microedition.rms.InvalidRecordIDException import InvalidRecordIDException
; from javax.microedition.rms.RecordStore import RecordStore
; from javax.microedition.rms.RecordStoreException import RecordStoreException
; from javax.microedition.rms.RecordStoreNotOpenException import RecordStoreNotOpenException
; from org.allbinary.logic.NullUtil import NullUtil
(defn _TsUtil_instance []
  (return (TsUtil)))

(lazy_static TsUtil "instance" _TsUtil_instance)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.lang.Double [Double])
(import java.lang.Float [Float])

