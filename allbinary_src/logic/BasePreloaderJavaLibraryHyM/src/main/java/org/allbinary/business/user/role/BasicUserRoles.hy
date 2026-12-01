; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
; package org.allbinary.business.user.role
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicUserRoles []
  (setv #^ BasicUserRoles instance None)
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.roleVector (BasicArrayListD))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BasicUserRoles.instance))
  (defn getRole [self role]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv roleVector (self.getAll))
    (setv size (roleVector.size))
    (for [index (range 0 size)]
      (setv userRole (roleVector.get index))
      (when (= (- (> role (str userRole)) (< role (str userRole))) 0)
        (return userRole)))
    (raise (Exception "Unable to get role - Unknown Role")))
  (defn getAll [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.roleVector)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _BasicUserRoles_instance []
  (return (BasicUserRoles)))

(lazy_static BasicUserRoles "instance" _BasicUserRoles_instance)

