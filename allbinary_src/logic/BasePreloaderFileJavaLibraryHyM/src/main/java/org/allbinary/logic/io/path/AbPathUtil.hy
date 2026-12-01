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
; package org.allbinary.logic.io.path
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AbPathUtil []
  (setv #^ AbPathUtil instance None)
  (defn _init_fields [self]
    (setv self.NO_ABPATH (AbPath.createAbPath))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AbPathUtil.instance)))

(import org.allbinary.logic.io.path.AbPath [AbPath])
(defn _AbPathUtil_instance []
  (return (AbPathUtil)))

(lazy_static AbPathUtil "instance" _AbPathUtil_instance)

