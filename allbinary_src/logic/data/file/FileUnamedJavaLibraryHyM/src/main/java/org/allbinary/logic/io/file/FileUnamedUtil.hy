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
; package org.allbinary.logic.io.file
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FileUnamedUtil []
  (setv #^ FileUnamedUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv self.commonSeps (CommonSeps.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return FileUnamedUtil.instance))
  (defn process [self string]
    (setv simplifiedString (string.lower))
    (setv simplifiedString (simplifiedString.replace self.commonSeps.SPACE self.commonSeps.UNDERSCORE))
    (setv simplifiedString (simplifiedString.replace self.commonSeps.DASH self.commonSeps.UNDERSCORE))
    (return simplifiedString)))

; from org.allbinary.string.CommonSeps import CommonSeps
(defn _FileUnamedUtil_instance []
  (return (FileUnamedUtil)))

(lazy_static FileUnamedUtil "instance" _FileUnamedUtil_instance)

