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
; package admin.taghelpers
(import __future__ [annotations])
(import admin.taghelpers.TableInterface [TableInterface])
(defclass Table [TableInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn drop [self]
    (raise (RuntimeError)))
  (defn create [self]
    (raise (RuntimeError)))
  (defn restore [self]
    (raise (RuntimeError)))
  (defn backup [self]
    (raise (RuntimeError)))
  (defn insert [self]
    (raise (RuntimeError)))
  (defn delete [self]
    (raise (RuntimeError)))
  (defn update [self]
    (raise (RuntimeError))))

; from org.allbinary.string.CommonStrings import CommonStrings

