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
; package org.allbinary.logic.system.loader
; Java interface
(import __future__ [annotations])
(defclass SecuredNativeLibraryInterface []
  (defn load [self]
    (raise (NotImplementedError)))
  (defn unload [self]
    (raise (NotImplementedError)))
  (defn unlock [self key]
    (raise (NotImplementedError)))
  (defn getLibraryName [self]
    (raise (NotImplementedError)))
  (defn getName [self]
    (raise (NotImplementedError))))


