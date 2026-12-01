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
(import java.io.OutputStream [OutputStream])
(defclass [java_inherited_overloads] AbFileOutputStream [OutputStream]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "fileOutputStream" None))
    None)
  (defn _init_fields [self]
    (when (not-in "fileOutputStream" (vars self))
      (setv self.fileOutputStream None))
    None)
  (defn [staticmethod] createFromAbFile [file]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (return (AbFileOutputStream (FileOutputStream (AbFileNativeUtil.get file)))))
  (defn [staticmethod] createFromAbFileAppend [file append]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return (AbFileOutputStream (FileOutputStream (file.getPath)))))
  (defn [staticmethod] createFromFilePath [name]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import java.io.FileOutputStream [FileOutputStream])
    (return (AbFileOutputStream (FileOutputStream name))))
  (defn [staticmethod] createFromFilePathAppend [name append]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import java.io.FileOutputStream [FileOutputStream])
    (return (AbFileOutputStream (FileOutputStream name))))
  (defn __init__ [self fileOutputStream]
    (__class__._java_defaults self)
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import java.io.FileOutputStream [FileOutputStream])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.fileOutputStream fileOutputStream)
    None)
  (defn close [self]
    (self.fileOutputStream.close)
    None)
  (defn getChannel [self]
    (return (self.fileOutputStream.getChannel)))
  (defn write_j1_1 [self buffer]
    (self.fileOutputStream.write buffer)
    None)
  (defn write_j3 [self buffer offset count]
    (self.fileOutputStream.write buffer offset count)
    None)
  (defn write_j1_2 [self b]
    (self.fileOutputStream.write b)
    None)
  (defn write [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) list)))
      (return ((. (get __class__.__dict__ "write_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "write_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "write_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (write #* args)))))

; from java.io.FileNotFoundException import FileNotFoundException
; from java.io.FileOutputStream import FileOutputStream
; from java.io.IOException import IOException
; from java.nio.channels.FileChannel import FileChannel
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil

