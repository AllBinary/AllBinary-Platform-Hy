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
; package org.allbinary.logic.java.number
(import __future__ [annotations])
(defclass LongUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] fillIn [end]
    (import org.allbinary.logic.java.number.LongData [LongData])
    (import org.allbinary.logic.java.number.LongData [LongData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv frameStringBuffer (StringMaker))
    (when (< (frameStringBuffer.length) LongData.MAX_LONG_LENGTH)
      (setv commonPhoneStrings (CommonPhoneStrings.getInstance))
      (setv size (- LongData.MAX_LONG_LENGTH (frameStringBuffer.length)))
      (for [index (range 0 size)]
        (frameStringBuffer.append commonPhoneStrings.ZERO)))
    (frameStringBuffer.append end)
    (return (str frameStringBuffer))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings

