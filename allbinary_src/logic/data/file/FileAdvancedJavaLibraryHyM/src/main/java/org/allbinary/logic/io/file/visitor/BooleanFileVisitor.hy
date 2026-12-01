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
(import org.allbinary.logic.util.visitor.VisitorInterface [VisitorInterface])
(defclass BooleanFileVisitor [VisitorInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "filterStringBasicArrayList" (vars self))
      (setv self.filterStringBasicArrayList None))
    None)
  (defn __init__ [self filterStringBasicArrayList]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (__class__._init_fields self)
    (self.setFilterStringBasicArrayList filterStringBasicArrayList)
    (PreLogUtil.put (+ "Filter BasicArrayList: " (str (self.getFilterStringBasicArrayList))) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn visit_j1_1 [self anyType]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return (self.visit anyType)))
  (defn visit_j1_2 [self file]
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
  (defn setFilterStringBasicArrayList [self filterStringBasicArrayList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.filterStringBasicArrayList filterStringBasicArrayList)
    None)
  (defn visit_j2 [self file fileNameString]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (return False))
  (defn visit [self #* args]
    (when (and (= (len args) 1) True)
      (return ((. (get __class__.__dict__ "visit_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "visit_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "visit_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (visit #* args)))))

; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList

