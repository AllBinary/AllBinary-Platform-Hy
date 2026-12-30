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
; package org.allbinary.logic.io.file
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileLockUtil []
  (setv #^ FileLockUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return FileLockUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getAll [self #^ BasicArrayList vector #^ bool isReturnOnFailure]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv fileLockVector (BasicArrayListD))
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv file (vector.get index))
      (setv fileLock ((if (= (. (type self) __name__) "FileLockUtil") (getattr self "getLock_j1_1" self.getLock) self.getLock) file))
      (cond
        (is-not fileLock None)
          (do
            (self.logUtil.putF (+ "File Lock Obtained: " (if (is-not (setx _js (file.getAbsolutePath)) None) _js "null")) self "getAll")
            (fileLockVector.add fileLock))
        isReturnOnFailure
          (do
            (self.logUtil.putF (+ "Total Locks Obtained: " (str (fileLockVector.size))) self "getAll")
            (return fileLockVector))))
    (self.logUtil.putF (+ "Total Locks Obtained: " (str (fileLockVector.size))) self "getAll")
    (return fileLockVector))
  (defn getAllPossible [self #^ BasicArrayList vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return (self.getAll vector False)))
  (defn getAllOrNone [self #^ BasicArrayList vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv fileLockVector (self.getAll vector True))
    (if (!= (vector.size) (fileLockVector.size))
      (return (BasicArrayListD))
      (return fileLockVector))
    None)
  (defn getLock_j1_1 [self #^ AbFile file]
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (try
      (return ((if (= (. (type self) __name__) "FileLockUtil") (getattr self "getLock_j1_2" self.getLock) self.getLock) (AbFileOutputStream.createFromAbFileAppend file True)))
      (except [e Exception]
        (self.logUtil.put "Exception returns null" self "getLock" e)
        (return None))
      (finally
        None))
    None)
  (defn getLock_j1_2 [self #^ AbFileOutputStream fileOutputStream]
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (try
      (setv fileLock ((if (= (. (type self) __name__) "FileLockUtil") (getattr self "getLock_j1_3" self.getLock) self.getLock) (fileOutputStream.getChannel)))
      (return fileLock)
      (except [e Exception]
        (self.logUtil.put "Exception returns null" self "getLock" e)
        (return None))
      (finally
        (self.logUtil.putF "Finally - Closing FileOutputStream" self "getLock")
        (. (StreamUtil.getInstance) (close fileOutputStream))))
    None)
  (defn getLock_j1_3 [self #^ FileChannel fileChannel]
    (try
      (setv fileLock (fileChannel.tryLock))
      (return fileLock)
      (except [e Exception]
        (self.logUtil.put "Exception returns null" self "getLock" e)
        (return None))
      (finally
        (self.logUtil.putF "Finally - Closing FileChannel" self "getLock")
        (fileChannel.close)))
    None)
  (defn getLock [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFile")))))
      (return ((. (get __class__.__dict__ "getLock_j1_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFileOutputStream")))))
      (return ((. (get __class__.__dict__ "getLock_j1_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getLock_j1_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getLock_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getLock #* args)))))

; from java.nio.channels.FileChannel import FileChannel
; from java.nio.channels.FileLock import FileLock
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.AbFileOutputStream import AbFileOutputStream
; from org.allbinary.logic.io.StreamUtil import StreamUtil
(defn _FileLockUtil_instance []
  (return (FileLockUtil)))

(lazy_static FileLockUtil "instance" _FileLockUtil_instance)

