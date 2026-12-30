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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
; Java interface
(defclass [java_inherited_overloads] TransformInfoInterface [TableMappingInterface]
  (defn log [self]
    (raise (NotImplementedError)))
  (defn override [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError)))
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn setStoreName [self #^ str value]
    (raise (NotImplementedError)))
  (defn getStoreName [self]
    (raise (NotImplementedError)))
  (defn getObjectFile [self]
    (raise (NotImplementedError)))
  (defn getObject [self]
    (raise (NotImplementedError)))
  (defn getTemplateFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn getTemplateFile [self]
    (raise (NotImplementedError)))
  (defn getTemplate [self]
    (raise (NotImplementedError)))
  (defn getDataFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn getDataFile [self]
    (raise (NotImplementedError)))
  (defn getDataDocument [self]
    (import org.w3c.dom.Document [Document])
    (raise (NotImplementedError)))
  (defn setName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setObjectFile [self #^ str value]
    (raise (NotImplementedError)))
  (defn setObject [self #^ object anyType]
    (raise (NotImplementedError)))
  (defn setObjectConfigInterface [self #^ TransformInfoObjectConfigInterface transformInfoObjectConfigInterface]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (raise (NotImplementedError)))
  (defn getObjectConfigInterface [self]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (raise (NotImplementedError)))
  (defn setTemplateFile [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTemplate [self #^ str value]
    (raise (NotImplementedError)))
  (defn setDataFile [self #^ str value]
    (raise (NotImplementedError)))
  (defn setData [self #^ str value]
    (raise (NotImplementedError)))
  (defn setChild [self]
    (raise (NotImplementedError)))
  (defn isChild [self]
    (raise (NotImplementedError))))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface import TransformInfoObjectConfigInterface
; from org.w3c.dom.Document import Document

