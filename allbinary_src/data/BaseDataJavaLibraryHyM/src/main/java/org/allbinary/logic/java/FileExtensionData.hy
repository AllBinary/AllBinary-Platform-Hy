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
; package org.allbinary.logic.java
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileExtensionData []
  (setv #^ FileExtensionData instance None)
  (defn _init_fields [self]
    (setv self.DOT_JAVA_SOURCE ".java")
    (setv self.JAVA_SOURCE "java")
    None)
  (defn [staticmethod] getInstance []
    (return FileExtensionData.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None))

(defn _FileExtensionData_instance []
  (return (FileExtensionData)))

(lazy_static FileExtensionData "instance" _FileExtensionData_instance)

