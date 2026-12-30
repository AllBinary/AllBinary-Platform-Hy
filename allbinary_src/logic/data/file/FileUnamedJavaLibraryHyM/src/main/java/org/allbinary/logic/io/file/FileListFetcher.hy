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
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import traceback)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileListFetcher []
  (setv #^ FileListFetcher instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.io.file.directory.SubDirectory [SubDirectory])
    (setv self.subDirectory (SubDirectory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return FileListFetcher.instance))
  (defn getFiles_j1 [self #^ str path]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv files (self.subDirectory.search (AbFile.createAbFile path)))
      (return files)
      (except [e Exception]
        (traceback.print_exception e)
        (print (+ "Error: " (java_str e) "\nMsg: " (if (is-not (setx _js (str e)) None) _js "null")))))
    (return None))
  (defn getFiles_j2_1 [self #^ str path #^ (get list str) includeExtensions]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor [DirectoryOrIncludeFileExtensionBooleanFileVisitor])
    (import org.allbinary.logic.io.file.filter.VisitorFileFilter [VisitorFileFilter])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (setv includeExtensionBasicArrayList (BasicArrayListD))
      (setv size (len includeExtensions))
      (for [index (range 0 size)]
        (includeExtensionBasicArrayList.add (get includeExtensions index)))
      (setv visitorFileFilter (VisitorFileFilter (DirectoryOrIncludeFileExtensionBooleanFileVisitor includeExtensionBasicArrayList)))
      (setv files (self.subDirectory.search visitorFileFilter (AbFile.createAbFile path)))
      (return files)
      (except [e Exception]
        (traceback.print_exception e)
        (print (+ "Error: " (java_str e) "\nMsg: " (if (is-not (setx _js (str e)) None) _js "null")))))
    (return None))
  (defn getFiles_j2_2 [self #^ str path #^ str includeExtension]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor [DirectoryOrIncludeFileExtensionBooleanFileVisitor])
    (import org.allbinary.logic.io.file.filter.VisitorFileFilter [VisitorFileFilter])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (setv includeExtensionBasicArrayList (BasicArrayListD))
      (includeExtensionBasicArrayList.add includeExtension)
      (setv visitorFileFilter (VisitorFileFilter (DirectoryOrIncludeFileExtensionBooleanFileVisitor includeExtensionBasicArrayList)))
      (setv files (self.subDirectory.search visitorFileFilter (AbFile.createAbFile path)))
      (return files)
      (except [e Exception]
        (traceback.print_exception e)
        (print (+ "Error: " (java_str e) "\nMsg: " (if (is-not (setx _js (str e)) None) _js "null")))))
    (return None))
  (defn getFiles_j3 [self #^ str path #^ str pathIncludes #^ str includeExtension]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor [DirectoryOrIncludeFileExtensionBooleanFileVisitor])
    (import org.allbinary.logic.io.file.filter.VisitorFileFilter [VisitorFileFilter])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (setv includeExtensionBasicArrayList (BasicArrayListD))
      (includeExtensionBasicArrayList.add includeExtension)
      (setv visitorFileFilter (VisitorFileFilter (DirectoryOrIncludeFileExtensionBooleanFileVisitor includeExtensionBasicArrayList pathIncludes)))
      (setv files (self.subDirectory.search visitorFileFilter (AbFile.createAbFile path)))
      (return files)
      (except [e Exception]
        (traceback.print_exception e)
        (print (+ "Error: " (java_str e) "\nMsg: " (if (is-not (setx _js (str e)) None) _js "null")))))
    (return None))
  (defn getFiles [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (isinstance (get args 1) list)))
      (return ((. (get __class__.__dict__ "getFiles_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "getFiles_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getFiles_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getFiles #* args))))
  (defn getTrackedFiles_j2_1 [self #^ str path #^ (get list str) includeExtensions]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor [DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor])
    (import org.allbinary.logic.io.file.filter.VisitorFileFilter [VisitorFileFilter])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (setv includeExtensionBasicArrayList (BasicArrayListD))
      (setv size (len includeExtensions))
      (for [index (range 0 size)]
        (includeExtensionBasicArrayList.add (get includeExtensions index)))
      (setv visitorFileFilter (VisitorFileFilter (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor includeExtensionBasicArrayList)))
      (setv files (self.subDirectory.search visitorFileFilter (AbFile.createAbFile path)))
      (return files)
      (except [e Exception]
        (traceback.print_exception e)
        (print (+ "Error: " (java_str e) "\nMsg: " (if (is-not (setx _js (str e)) None) _js "null")))))
    (return None))
  (defn getTrackedFiles_j2_2 [self #^ str path #^ str includeExtension]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor [DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor])
    (import org.allbinary.logic.io.file.filter.VisitorFileFilter [VisitorFileFilter])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (try
      (setv includeExtensionBasicArrayList (BasicArrayListD))
      (includeExtensionBasicArrayList.add includeExtension)
      (setv visitorFileFilter (VisitorFileFilter (DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor includeExtensionBasicArrayList)))
      (setv files (self.subDirectory.search visitorFileFilter (AbFile.createAbFile path)))
      (return files)
      (except [e Exception]
        (traceback.print_exception e)
        (print (+ "Error: " (java_str e) "\nMsg: " (if (is-not (setx _js (str e)) None) _js "null")))))
    (return None))
  (defn getTrackedFiles [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (isinstance (get args 1) list)))
      (return ((. (get __class__.__dict__ "getTrackedFiles_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "getTrackedFiles_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getTrackedFiles_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getTrackedFiles #* args))))
  (defn getDirectories [self #^ str path]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor [DirectoryBooleanFileVisitor])
    (import org.allbinary.logic.io.file.filter.VisitorFileFilter [VisitorFileFilter])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv visitorFileFilter (VisitorFileFilter (DirectoryBooleanFileVisitor)))
      (setv files (self.subDirectory.search visitorFileFilter (AbFile.createAbFile path)))
      (return files)
      (except [e Exception]
        (traceback.print_exception e)
        (print (+ "Error: " (java_str e) "\nMsg: " (if (is-not (setx _js (str e)) None) _js "null")))))
    (return None)))

; from org.allbinary.logic.io.file.directory.DirectoryBooleanFileVisitor import DirectoryBooleanFileVisitor
; from org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor import DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor
; from org.allbinary.logic.io.file.directory.DirectoryOrIncludeFileExtensionBooleanFileVisitor import DirectoryOrIncludeFileExtensionBooleanFileVisitor
; from org.allbinary.logic.io.file.directory.SubDirectory import SubDirectory
; from org.allbinary.logic.io.file.filter.VisitorFileFilter import VisitorFileFilter
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _FileListFetcher_instance []
  (return (FileListFetcher)))

(lazy_static FileListFetcher "instance" _FileListFetcher_instance)

