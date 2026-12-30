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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileStreamFactory []
  (setv #^ object SINGLETON None)
  (defn _init_fields [self]
    (when (not-in "context" (vars self))
      (setv self.context None))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is FileStreamFactory.SINGLETON (. (NullUtil.getInstance) NULL_OBJECT))
      (setv FileStreamFactory.SINGLETON (FileStreamFactory (. (ResourceUtil.getInstance) (getContext)))))
    (return FileStreamFactory.SINGLETON))
  (defn __init__ [self #^ Context context]
    (import android.content.Context [Context])
    (__class__._init_fields self)
    (setv self.context context)
    None)
  (defn getFileInputStreamInstance [self #^ str path #^ str fileName]
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (return (AbFileInputStream (. (self.getContext) (openFileInput fileName)))))
  (defn getFileOutputStreamInstance [self #^ str path #^ str fileName]
    (import org.allbinary.logic.io.AbFileOutputStream [AbFileOutputStream])
    (import android.content.Context [Context])
    (setv context (self.getContext))
    (context.deleteFile fileName)
    (return (AbFileOutputStream (context.openFileOutput fileName 0))))
  (defn delete [self #^ str path #^ str fileName]
    (. (self.getContext) (deleteFile fileName))
    None)
  (defn getContext [self]
    (import android.content.Context [Context])
    (return self.context)))

; from android.content.Context import Context
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.NullUtil import NullUtil
(defn _FileStreamFactory_SINGLETON []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static FileStreamFactory "SINGLETON" _FileStreamFactory_SINGLETON)

