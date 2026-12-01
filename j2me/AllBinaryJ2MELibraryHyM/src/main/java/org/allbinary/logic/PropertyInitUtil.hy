; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
; package org.allbinary.logic
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PropertyInitUtil []
  (setv #^ PropertyInitUtil instance None)
  (defn [staticmethod] getInstance [value]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv commonStrings (CommonStrings.getInstance))
    (setv logUtil (LogUtil.getInstance))
    (logUtil.putF (str (. (StringMaker) (append "PropertyInitUtil: ") (appendint value))) logUtil commonStrings.CONSTRUCTOR)
    (return PropertyInitUtil.instance)))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _PropertyInitUtil_instance []
  (return (PropertyInitUtil)))

(lazy_static PropertyInitUtil "instance" _PropertyInitUtil_instance)

