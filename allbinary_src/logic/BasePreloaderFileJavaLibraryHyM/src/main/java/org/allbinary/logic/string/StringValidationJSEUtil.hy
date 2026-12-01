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
; package org.allbinary.logic.string
(import __future__ [annotations])
(defclass StringValidationJSEUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] isBlank [string]
    (setv len_ (len string))
    (for [i (range 0 len_)]
      (setv c (get string i))
      (when (= (c.isspace) False)
        (return False)))
    (return True)))


