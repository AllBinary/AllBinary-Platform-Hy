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
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
;ActualPlatform
(defclass PreLogUtil []
  (setv #^ str LOG_SUCCESS "org.allbinary: ")
  (defn __init__ [self]
    None)
  (defn [staticmethod] put [#^ str specialMessage #^ object anyType #^ str functionName]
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
    (. (PlayN.getInstance) (log) (debug (+ (if (is-not PreLogUtil.LOG_SUCCESS None) PreLogUtil.LOG_SUCCESS "null") (if (is-not message None) message "null"))))
    None)
  (defn [staticmethod] putOE [#^ str specialMessage #^ object anyType #^ str functionName #^ object exception]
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
    (. (PlayN.getInstance) (log) (error (+ (if (is-not PreLogUtil.LOG_SUCCESS None) PreLogUtil.LOG_SUCCESS "null") (if (is-not message None) message "null")) exception))
    None)
  (defn [staticmethod] putS [#^ str specialMessage #^ str className #^ str functionName]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import playn.core.PlayN [PlayN])
    (setv message (. (LogFormatUtil.getInstance) (getS className functionName specialMessage)))
    (. (PlayN.getInstance) (log) (debug (+ (if (is-not PreLogUtil.LOG_SUCCESS None) PreLogUtil.LOG_SUCCESS "null") (if (is-not message None) message "null"))))
    None)
  (defn [staticmethod] putSE [#^ str specialMessage #^ str className #^ str functionName #^ object exception]
    (import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
    (import playn.core.PlayN [PlayN])
    (setv message (. (LogFormatUtil.getInstance) (get className functionName specialMessage exception)))
    (. (PlayN.getInstance) (log) (error (+ (if (is-not PreLogUtil.LOG_SUCCESS None) PreLogUtil.LOG_SUCCESS "null") (if (is-not message None) message "null")) exception))
    None)
  (defn [staticmethod] getClassName [#^ object anyType]
    (raise (NotImplementedError "UnsupportedOperationException: native method PreLogUtil.getClassName has a parameter or result type the Python JNI runtime does not pass"))))

; from jsinterop.annotations.JsType import JsType
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from playn.core.PlayN import PlayN

