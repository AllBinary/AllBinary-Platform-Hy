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
(defclass FileFactory []
  (setv #^ FileFactory SINGLETON None)
  (defn _init_fields [self]
    (when (not-in "context" (vars self))
      (setv self.context None))
    None)
  (defn __init__ [self #^ Context context]
    (import android.content.Context [Context])
    (__class__._init_fields self)
    (setv self.context context)
    None)
  (defn [staticmethod] getInstance_j0 []
    (return FileFactory.SINGLETON))
  (defn isFile [self #^ str path]
    (import java.io.FileNotFoundException [FileNotFoundException])
    (try
      (self.context.openFileInput path)
      (return True)
      (except [e FileNotFoundException]
        (return False)))
    None)
  (defn getContext [self]
    (import android.content.Context [Context])
    (return self.context))
  (defn getFile [self #^ str filePath]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return (AbFile.createAbFileFromRawPath filePath)))
  (defn getInstance_j2 [self #^ AbFile file #^ str childFilePath]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return (AbFile.createAbFileWithChild file childFilePath)))
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.io.FileNotFoundException import FileNotFoundException
; from android.content.Context import Context
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
(defn _FileFactory_SINGLETON []
  (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
  (return (FileFactory (. (ResourceUtil.getInstance) (getContext)))))

(lazy_static FileFactory "SINGLETON" _FileFactory_SINGLETON)

