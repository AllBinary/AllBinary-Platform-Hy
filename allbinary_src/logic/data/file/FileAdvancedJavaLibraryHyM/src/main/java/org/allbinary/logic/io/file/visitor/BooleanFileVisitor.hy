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
; package org.allbinary.logic.io.file.visitor
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.util.visitor.VisitorInterface [VisitorInterface])
(defclass BooleanFileVisitor [VisitorInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "filterStringBasicArrayList" (vars self))
      (setv self.filterStringBasicArrayList None))
    None)
  (defn __init__ [self #^ BasicArrayList filterStringBasicArrayList]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (self.setFilterStringBasicArrayList filterStringBasicArrayList)
    (PreLogUtil.put (+ "Filter BasicArrayList: " (if (is-not (setx _js (str (self.getFilterStringBasicArrayList))) None) _js "null")) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn visit_j1_1 [self #^ object anyType]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return ((if (= (. (type self) __name__) "BooleanFileVisitor") (getattr self "visit_j1_2" self.visit) self.visit) anyType)))
  (defn visit_j1_2 [self #^ AbFile file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv list_ (self.getFilterStringBasicArrayList))
    (setv size (list_.size))
    (setv nextFileFilterString None)
    (for [index (range 0 size)]
      (setv nextFileFilterString (list_.get index))
      (when (self.visit file nextFileFilterString)
        (return True)))
    (return False))
  (defn getFilterStringBasicArrayList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.filterStringBasicArrayList))
  (defn setFilterStringBasicArrayList [self #^ BasicArrayList filterStringBasicArrayList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.filterStringBasicArrayList filterStringBasicArrayList)
    None)
  (defn visit_j2 [self #^ AbFile file #^ str fileNameString]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return False))
  (defn visit [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbFile")))))
      (return ((. (get __class__.__dict__ "visit_j1_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "visit_j1_1") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "visit_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (visit #* args)))))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList

