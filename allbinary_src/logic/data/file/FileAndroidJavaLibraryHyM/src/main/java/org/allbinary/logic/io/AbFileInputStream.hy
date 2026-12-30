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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.io.InputStream [InputStream])
(defclass [java_inherited_overloads] AbFileInputStream [InputStream]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "fileInputStream" None))
    None)
  (defn _init_fields [self]
    (setv self.lockObject (object))
    (when (not-in "fileInputStream" (vars self))
      (setv self.fileInputStream None))
    None)
  (defn __init__ [self #^ FileInputStream fileInputStream]
    (__class__._java_defaults self)
    (import java.io.FileInputStream [FileInputStream])
    (import java.io.FileNotFoundException [FileNotFoundException])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.fileInputStream fileInputStream)
    None)
  (defn mark [self #^ int readlimit]
    (self.fileInputStream.mark readlimit)
    None)
  (defn markSupported [self]
    (return (self.fileInputStream.markSupported)))
  (defn reset [self]
    (with [(java_monitor self.lockObject)]
      (self.fileInputStream.reset))
    None)
  (defn available [self]
    (return (self.fileInputStream.available)))
  (defn close [self]
    (self.fileInputStream.close)
    None)
  (defn getChannel [self]
    (return (self.fileInputStream.getChannel)))
  (defn read_j0 [self]
    (return (self.fileInputStream.read)))
  (defn read_j1 [self #^ (get list int) b]
    (return (self.fileInputStream.read b)))
  (defn read_j3 [self #^ (get list int) buffer #^ int offset #^ int count]
    (return (self.fileInputStream.read buffer offset count)))
  (defn read [self #* args]
    (setv implementation (__class__.__dict__.get (+ "read_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (read #* args))))
  (defn skip [self #^ long n]
    (return (self.fileInputStream.skip n))))

; from java.io.FileInputStream import FileInputStream
; from java.io.FileNotFoundException import FileNotFoundException
; from java.io.IOException import IOException
; from java.nio.channels.FileChannel import FileChannel

