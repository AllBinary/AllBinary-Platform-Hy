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
; package org.allbinary.logic.communication.http
(import __future__ [annotations])
(defclass AcceptableResponse []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn __init__ [self candidate tagName index]
    (import org.allbinary.logic.communication.http.AcceptableResponseUtil [AcceptableResponseUtil])
    (__class__._init_fields self)
    (self.logUtil.putF tagName self self.commonStrings.CONSTRUCTOR)
    (setv acceptableResponseUtil (AcceptableResponseUtil.getInstance))
    (acceptableResponseUtil.candidateVector.addAt index candidate)
    (acceptableResponseUtil.tagNameVector.addAt index tagName)
    None))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings

