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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.io.InputStream [InputStream])
(defclass [java_inherited_overloads] AbFileInputStream [InputStream]
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "fileInputStream" None))
    None)
  (defn _init_fields [self]
    (when (not-in "fileInputStream" (vars self))
      (setv self.fileInputStream None))
    None)
  (defn __init__ [self fileInputStream]
    (__class__._java_defaults self)
    (import java.io.FileInputStream [FileInputStream])
    (import java.io.FileNotFoundException [FileNotFoundException])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.fileInputStream fileInputStream)
    None)
  (defn mark [self readlimit]
    (self.fileInputStream.mark readlimit)
    None)
  (defn markSupported [self]
    (return (self.fileInputStream.markSupported)))
  (defn reset [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_reset_unlocked") (__get__ self __class__)))))
    None)
  (defn _reset_unlocked [self]
    (self.fileInputStream.reset)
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
  (defn read_j1 [self b]
    (return (self.fileInputStream.read b)))
  (defn read_j3 [self buffer offset count]
    (return (self.fileInputStream.read buffer offset count)))
  (defn read [self #* args]
    (setv implementation (__class__.__dict__.get (+ "read_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (read #* args))))
  (defn skip [self n]
    (return (self.fileInputStream.skip n))))

; from java.io.FileInputStream import FileInputStream
; from java.io.FileNotFoundException import FileNotFoundException
; from java.io.IOException import IOException
; from java.nio.channels.FileChannel import FileChannel

