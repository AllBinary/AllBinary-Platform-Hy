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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SubDirectory []
  (setv #^ SubDirectory instance None)
  (defn _init_fields [self]
    (setv self.directory (Directory.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return SubDirectory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn search_j2_1 [self #^ FileFilter fileFilter #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "search_j3_1" self.directory.search) self.directory.search) fileFilter file True)))
  (defn search_j1 [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "search_j2_2" self.directory.search) self.directory.search) file True)))
  (defn search_j2_2 [self #^ str searchValue #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "search_j3_2" self.directory.search) self.directory.search) searchValue file True)))
  (defn search_j2_3 [self #^ int level #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return ((if (= (. (type self.directory) __name__) "Directory") (getattr self.directory "search_j3_3" self.directory.search) self.directory.search) level file True)))
  (defn search [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "FileFilter")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbFile")))))
      (return ((. (get __class__.__dict__ "search_j2_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbFile")))))
      (return ((. (get __class__.__dict__ "search_j2_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "search_j2_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "search_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (search #* args))))
  (defn [staticmethod] toString [#^ BasicArrayList files]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (setv NEW_LINE (. (CommonSeps.getInstance) NEW_LINE))
    (setv size (files.size))
    (for [index (range 0 size)]
      (setv file (files.get index))
      (stringBuffer.append (file.getPath))
      (stringBuffer.append NEW_LINE))
    (return (str stringBuffer))))

; from java.io.FileFilter import FileFilter
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
(import org.allbinary.logic.io.file.directory.Directory [Directory])
(defn _SubDirectory_instance []
  (return (SubDirectory)))

(lazy_static SubDirectory "instance" _SubDirectory_instance)

