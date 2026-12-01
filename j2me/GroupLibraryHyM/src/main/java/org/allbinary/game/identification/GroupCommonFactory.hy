; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.game.identification
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GroupCommonFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (setv self.ID (. (SmallIntegerSingletonFactory.getInstance) (getAt 10)))
    (setv self.GROUP_NAME_LABEL "Group Name: ")
    (setv self.ID_LABEL " Id: ")
    (setv self.ADDING_LABEL "Adding: ")
    (setv self.TO_LABEL " to: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (= GroupCommonFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv GroupCommonFactory.instance (GroupCommonFactory)))
    (return GroupCommonFactory.instance)))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
(defn _GroupCommonFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static GroupCommonFactory "instance" _GroupCommonFactory_instance)

