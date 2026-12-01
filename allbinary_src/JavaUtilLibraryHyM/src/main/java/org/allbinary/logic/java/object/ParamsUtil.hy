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
; package org.allbinary.logic.java.anyType
(import __future__ [annotations])
(defclass ParamsUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] viewParams [params]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (if (is-not params None)
      (do
        (setv stringBuffer (StringMaker))
        (for [index (range 0 (len params))]
          (stringBuffer.append " ")
          (stringBuffer.append (. (get params index) (getName))))
        (return (str stringBuffer)))
      (return "Params Null"))
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker

