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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.io.OutputStream [OutputStream])
(defclass [java_inherited_overloads] AbFileOutputStream [OutputStream]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "fileOutputStream" None))
    None)
  (defn _init_fields [self]
    (when (not-in "fileOutputStream" (vars self))
      (setv self.fileOutputStream None))
    None)
  (defn [staticmethod] createFromAbFile [#^ AbFile file]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (return (AbFileOutputStream (FileOutputStream (AbFileNativeUtil.get file)))))
  (defn [staticmethod] createFromAbFileAppend [#^ AbFile file #^ bool append]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return (AbFileOutputStream (FileOutputStream (file.getPath)))))
  (defn [staticmethod] createFromFilePath [#^ str name]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import java.io.FileOutputStream [FileOutputStream])
    (return (AbFileOutputStream (FileOutputStream name))))
  (defn [staticmethod] createFromFilePathAppend [#^ str name #^ bool append]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (import java.io.FileOutputStream [FileOutputStream])
    (return (AbFileOutputStream (FileOutputStream name))))
  (defn __init__ [self #^ FileOutputStream fileOutputStream]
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
  (defn write_j1_1 [self #^ (get list int) buffer]
    (self.fileOutputStream.write buffer)
    None)
  (defn write_j3 [self #^ (get list int) buffer #^ int offset #^ int count]
    (self.fileOutputStream.write buffer offset count)
    None)
  (defn write_j1_2 [self #^ int b]
    (self.fileOutputStream.write b)
    None)
  (defn write [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (and (isinstance (get args 0) list) (or (= (len (get args 0)) 0) (not (isinstance (get (get args 0) 0) #(str float)))))))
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

