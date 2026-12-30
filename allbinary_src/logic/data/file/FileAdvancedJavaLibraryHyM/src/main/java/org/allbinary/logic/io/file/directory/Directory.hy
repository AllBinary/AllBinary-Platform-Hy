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
; package org.allbinary.logic.io.file.directory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass Directory []
  (setv #^ Directory instance None)
  (defn [staticmethod] getInstance []
    (return Directory.instance))
  (defn __init__ [self]
    None)
  (defn create_j1_1 [self #^ AbPath directoryAbPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return ((if (= (. (type self) __name__) "Directory") (getattr self "create_j1_2" self.create) self.create) (directoryAbPath.toFileSystemString))))
  (defn remove_j1_1 [self #^ AbPath existingDirectoryAbPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    ((if (= (. (type self) __name__) "Directory") (getattr self "remove_j1_2" self.remove) self.remove) (existingDirectoryAbPath.toFileSystemString))
    None)
  (defn create_j1_2 [self #^ str directory]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileFactory [FileFactory])
    (try
      (setv directoryFile (. (FileFactory.getInstance) (getInstance directory)))
      (when (not (java_predicate directoryFile "isDirectory"))
        (PreLogUtil.put (+ "Creating Directories: " (if (is-not directory None) directory "null")) self "create")
        (when (not (directoryFile.mkdirs))
          (return False)))
      (return True)
      (except [e Exception]
        (PreLogUtil.putOE (+ "Error Creating Directories: " (if (is-not directory None) directory "null")) self "create" e)
        (return False)))
    None)
  (defn create [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbPath")))))
      (return ((. (get __class__.__dict__ "create_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "create_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "create_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (create #* args))))
  (defn remove_j1_2 [self #^ str existingDirectory]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileFactory [FileFactory])
    (setv existingDirectoryFile (. (FileFactory.getInstance) (getInstance existingDirectory)))
    (if (java_predicate existingDirectoryFile "isDirectory")
      (cond
        (> (len (existingDirectoryFile.list_)) 0)
          (raise (Exception (+ "Did not remove category: " (if (is-not existingDirectory None) existingDirectory "null") " because files exist")))
        (existingDirectoryFile.delete)
          (PreLogUtil.put (+ "Successfully Removed: " (if (is-not existingDirectory None) existingDirectory "null")) "Directory" "remove"))
      (raise (Exception (+ "Category Directory Is Missing:" (if (is-not existingDirectory None) existingDirectory "null")))))
    None)
  (defn remove [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbPath")))))
      (return ((. (get __class__.__dict__ "remove_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "remove_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "remove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (remove #* args))))
  (defn search_j2_1 [self #^ FileFilter fileFilter #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return ((if (= (. (type self) __name__) "Directory") (getattr self "search_j3_1" self.search) self.search) fileFilter file False)))
  (defn search_j3_1 [self #^ FileFilter fileFilter #^ AbFile file #^ bool isRecursiveSearch]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv fileList (BasicArrayListD))
    (setv recursiveFileList None)
    (when (java_predicate file "isDirectory")
      (setv fileArray (file.listFilesFileFilter fileFilter))
      (when (is fileArray None)
        (return fileList))
      (setv files (FileWrapperUtil.wrapFiles fileArray))
      (when (is files None)
        (return fileList))
      (setv size (len files))
      (for [index (range 0 size)]
        (fileList.add (get files index))
        (when isRecursiveSearch
          (setv recursiveFileList ((if (= (. (type self) __name__) "Directory") (getattr self "search_j3_1" self.search) self.search) fileFilter (get files index) isRecursiveSearch))
          (fileList.addAllList recursiveFileList))))
    (return fileList))
  (defn search_j1 [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return ((if (= (. (type self) __name__) "Directory") (getattr self "search_j2_2" self.search) self.search) file False)))
  (defn search_j2_2 [self #^ AbFile file #^ bool isRecursiveSearch]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv fileList (BasicArrayListD))
    (setv recursiveFileList None)
    (when (java_predicate file "isDirectory")
      (setv fileArray (file.listFiles))
      (when (is fileArray None)
        (return fileList))
      (setv files (FileWrapperUtil.wrapFiles fileArray))
      (when (is files None)
        (return fileList))
      (for [index (range 0 (len files))]
        (fileList.add (get files index))
        (when isRecursiveSearch
          (setv recursiveFileList ((if (= (. (type self) __name__) "Directory") (getattr self "search_j2_2" self.search) self.search) (get files index) isRecursiveSearch))
          (fileList.addAllList recursiveFileList))))
    (return fileList))
  (defn search_j2_3 [self #^ str searchValue #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return ((if (= (. (type self) __name__) "Directory") (getattr self "search_j3_2" self.search) self.search) searchValue file False)))
  (defn search_j3_2 [self #^ str searchValue #^ AbFile file #^ bool isRecursiveSearch]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv fileList (BasicArrayListD))
    (setv recursiveFileList None)
    (when (java_predicate file "isDirectory")
      (setv fileArray (file.listFiles))
      (when (is fileArray None)
        (return fileList))
      (setv files (FileWrapperUtil.wrapFiles fileArray))
      (when (is files None)
        (return fileList))
      (for [index (range 0 (len files))]
        (when (>= (. (get files index) (getPath) (find searchValue)) 0)
          (fileList.add (get files index)))
        (when isRecursiveSearch
          (setv recursiveFileList ((if (= (. (type self) __name__) "Directory") (getattr self "search_j3_2" self.search) self.search) searchValue (get files index) isRecursiveSearch))
          (fileList.addAllList recursiveFileList))))
    (return fileList))
  (defn search_j2_4 [self #^ int level #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return ((if (= (. (type self) __name__) "Directory") (getattr self "search_j3_3" self.search) self.search) level file False)))
  (defn search_j3_3 [self #^ int level #^ AbFile file #^ bool isRecursiveSearch]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv fileList (BasicArrayListD))
    (setv recursiveFileList None)
    (when (java_predicate file "isDirectory")
      (setv fileArray (file.listFiles))
      (when (is fileArray None)
        (return fileList))
      (setv files (FileWrapperUtil.wrapFiles fileArray))
      (when (is files None)
        (return fileList))
      (for [index (range 0 (len files))]
        (fileList.add (get files index))
        (when (<= level 0)
          (return fileList))
        (setv recursiveFileList ((if (= (. (type self) __name__) "Directory") (getattr self "search_j3_3" self.search) self.search) (if (and (<= (setx _jw (- level 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (get files index) isRecursiveSearch))
        (fileList.addAllList recursiveFileList)))
    (return fileList))
  (defn search [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "FileFilter")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbFile")))))
      (return ((. (get __class__.__dict__ "search_j2_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFile")))) (isinstance (get args 1) bool))
      (return ((. (get __class__.__dict__ "search_j2_2") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbFile")))))
      (return ((. (get __class__.__dict__ "search_j2_3") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "search_j2_4") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "FileFilter")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbFile")))) (isinstance (get args 2) bool))
      (return ((. (get __class__.__dict__ "search_j3_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbFile")))) (isinstance (get args 2) bool))
      (return ((. (get __class__.__dict__ "search_j3_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "search_j3_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "search_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (search #* args)))))

; from java.io.FileFilter import FileFilter
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileFactory import FileFactory
; from org.allbinary.logic.io.file.FileWrapperUtil import FileWrapperUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _Directory_instance []
  (return (Directory)))

(lazy_static Directory "instance" _Directory_instance)

