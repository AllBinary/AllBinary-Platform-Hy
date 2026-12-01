; 
; AllBinary Open License Version 1 
; Copyright (c) 2022 AllBinary 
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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(defclass ClientInformationFactory []
  (defn getInstance [self]
    (import org.allbinary.logic.system.security.licensing.ClientInformation [ClientInformation])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv logUtil (LogUtil.getInstance))
    (setv commonStrings (CommonStrings.getInstance))
    (logUtil.putF commonStrings.NOT_IMPLEMENTED self commonStrings.GET_INSTANCE)
    (setv stringUtil (StringUtil.getInstance))
    (return (ClientInformation stringUtil.NULL_STRING stringUtil.NULL_STRING stringUtil.NULL_STRING stringUtil.NULL_STRING))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings

