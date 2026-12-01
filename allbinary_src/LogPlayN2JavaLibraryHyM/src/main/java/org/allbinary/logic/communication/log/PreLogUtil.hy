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
; package org.allbinary.logic.communication.log
;ActualPlatform
(import __future__ [annotations])
(defclass PreLogUtil []
  (setv #^ str LOG_SUCCESS "org.allbinary: ")
  (defn __init__ [self]
    None)
  (defn [staticmethod] put [specialMessage anyType functionName]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import playn.core.PlayN [PlayN])
    (setv className (PreLogUtil.getClassName anyType))
    (when (is className None)
      (setv className (. (CommonStrings.getInstance) EMPTY)))
    (setv className (str (. (StringMaker) (append className) (append (. (CommonSeps.getInstance) FORWARD_SLASH)) (append (. (StringUtil.getInstance) (toString anyType))))))
    (setv message (. (LogFormatUtil.getInstance) (getS className functionName specialMessage)))
    (. (PlayN.getInstance) (log) (debug (+ (str PreLogUtil.LOG_SUCCESS) message)))
    None)
  (defn [staticmethod] putOE [specialMessage anyType functionName exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import playn.core.PlayN [PlayN])
    (setv className (PreLogUtil.getClassName anyType))
    (when (is className None)
      (setv className (. (CommonStrings.getInstance) EMPTY)))
    (setv className (str (. (StringMaker) (append className) (append (. (CommonSeps.getInstance) FORWARD_SLASH)) (append (. (StringUtil.getInstance) (toString anyType))))))
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (. (PlayN.getInstance) (log) (error (+ (str PreLogUtil.LOG_SUCCESS) message) exception))
    None)
  (defn [staticmethod] putS [specialMessage className functionName]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import playn.core.PlayN [PlayN])
    (setv message (. (LogFormatUtil.getInstance) (getS className functionName specialMessage)))
    (. (PlayN.getInstance) (log) (debug (+ (str PreLogUtil.LOG_SUCCESS) message)))
    None)
  (defn [staticmethod] putSE [specialMessage className functionName exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import playn.core.PlayN [PlayN])
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (. (PlayN.getInstance) (log) (error (+ (str PreLogUtil.LOG_SUCCESS) message) exception))
    None)
  (defn [staticmethod] getClassName [anyType]
    (raise (NotImplementedError "UnsupportedOperationException: native method PreLogUtil.getClassName has a parameter or result type the Python JNI runtime does not pass"))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from playn.core.PlayN import PlayN

