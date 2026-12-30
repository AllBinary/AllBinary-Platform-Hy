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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
(defclass FileTableMapping [TableMappingInterface]
  (defn _init_fields [self]
    (when (not-in "file" (vars self))
      (setv self.file None))
    None)
  (defn __init__ [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (__class__._init_fields self)
    (setv self.file file)
    None)
  (defn getKey [self]
    (return (self.file.getPath)))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv filePropertyVector (BasicArrayListD))
    (filePropertyVector.add (self.file.getAbsolutePath))
    (filePropertyVector.add (self.file.getCanonicalPath))
    (filePropertyVector.add (self.file.getName))
    (filePropertyVector.add (self.file.getParent))
    (filePropertyVector.add (self.file.getPath))
    (return filePropertyVector))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.io.file.FileData [FileData])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.io.path.PathUtil [PathUtil])
    (setv filePropertyHashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv pathData (AbPathData.getInstance))
    (setv pathUtil (PathUtil.getInstance))
    (setv rootFileName (pathData.getNameFromPath (pathUtil.getWithoutExtension (self.file.getPath))))
    (setv fileData (FileData.getInstance))
    (filePropertyHashMap.put fileData.ROOT_NAME rootFileName)
    (filePropertyHashMap.put fileData.ISFILE (str (bool (java_predicate self.file "isFile"))))
    (filePropertyHashMap.put fileData.ISDIRECTORY (str (bool (java_predicate self.file "isDirectory"))))
    (filePropertyHashMap.put fileData.ISHIDDEN (str (bool (java_predicate self.file "isHidden"))))
    (filePropertyHashMap.put fileData.ISABSOLUTE (str (bool (java_predicate self.file "isAbsolute"))))
    (filePropertyHashMap.put fileData.ABSOLUTE_PATH (self.file.getAbsolutePath))
    (filePropertyHashMap.put fileData.CANONICAL_PATH (self.file.getCanonicalPath))
    (filePropertyHashMap.put fileData.NAME (self.file.getName))
    (filePropertyHashMap.put fileData.PARENT (self.file.getParent))
    (filePropertyHashMap.put fileData.PATH (self.file.getPath))
    (return filePropertyHashMap)))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileData import FileData
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.io.path.PathUtil import PathUtil

