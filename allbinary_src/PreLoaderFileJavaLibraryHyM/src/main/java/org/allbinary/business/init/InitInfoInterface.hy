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
; package org.allbinary.business.init
; Java interface
(import __future__ [annotations])
(defclass InitInfoInterface []
  (defn isTesting [self]
    (raise (NotImplementedError)))
  (defn getTesting [self]
    (raise (NotImplementedError)))
  (defn getTestHtmlPath [self]
    (raise (NotImplementedError)))
  (defn getMainPath [self]
    (raise (NotImplementedError)))
  (defn setTesting [self value]
    (raise (NotImplementedError)))
  (defn setTestHtmlPath [self value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn setMainPath [self value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn isTestingValid [self testing]
    (raise (NotImplementedError)))
  (defn isTestHtmlPathValid [self value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn isMainPathValid [self value]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError))))

; from org.allbinary.logic.io.path.AbPath import AbPath

