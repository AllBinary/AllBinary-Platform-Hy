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
(defclass PrimitiveArrayToString []
  (defn [staticmethod] toString [floats]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (for [index (range 0 (len floats))]
      (stringBuffer.appendfloat (get floats index)))
    (return (str stringBuffer))))

; from org.allbinary.logic.string.StringMaker import StringMaker

