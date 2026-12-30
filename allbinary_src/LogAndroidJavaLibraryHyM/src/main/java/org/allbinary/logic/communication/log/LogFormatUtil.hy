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
(import java.lang.JavaRuntimeStatic [lazy_static])
;ActualPlatform
(defclass LogFormatUtil []
  (setv #^ LogFormatUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.java.exception.ExceptionUtil [ExceptionUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.time.TimeStampUtil [TimeStampUtil])
    (setv self.timeStampUtil (TimeStampUtil.getInstance))
    (setv self.commonSeps (CommonSeps.getInstance))
    (setv self.NONE "None")
    (setv self.LOG_ERROR "\nLog-Error: ")
    (setv self.EMPTY "Empty")
    (setv self.STACK_TRACE "\nStack Trace: ")
    (setv self.TIME "Time: ")
    (setv self.CLASS_NAME self.commonSeps.SPACE)
    (setv self.FUNCTION_CALL (. (CommonLabels.getInstance) COLON_SEP))
    (setv self.SPECIAL_MESSAGE "> ")
    (setv self.stringUtil (StringUtil.getInstance))
    (setv self.exceptionUtil (ExceptionUtil.getInstance))
    (setv self.nullUtil (NullUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return LogFormatUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn get [self #^ str className #^ str functionName #^ str specialMessage #^ object exception]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (self.getF className functionName))
    (stringBuffer.append (self.getO exception))
    (stringBuffer.append self.SPECIAL_MESSAGE)
    (stringBuffer.append specialMessage)
    (stringBuffer.append self.commonSeps.NEW_LINE)
    (return (str stringBuffer)))
  (defn getS [self #^ str className #^ str functionName #^ str specialMessage]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (self.getF className functionName))
    (stringBuffer.append self.SPECIAL_MESSAGE)
    (stringBuffer.append specialMessage)
    (stringBuffer.append self.commonSeps.NEW_LINE)
    (return (str stringBuffer)))
  (defn getF [self #^ str className #^ str functionName]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (when (is functionName None)
      (setv functionName self.NONE))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.TIME)
    (stringBuffer.append (self.timeStampUtil.getAsString))
    (stringBuffer.append self.CLASS_NAME)
    (stringBuffer.append className)
    (stringBuffer.append self.FUNCTION_CALL)
    (stringBuffer.append functionName)
    (return stringBuffer))
  (defn getO [self #^ object exception]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (if (is-not exception self.nullUtil.NULL_OBJECT)
      (do
        (setv stringBuffer (StringMaker))
        (stringBuffer.append self.LOG_ERROR)
        (setv exceptionAsString (str exception))
        (if (is-not exceptionAsString None)
          (stringBuffer.append exceptionAsString)
          (stringBuffer.append self.EMPTY))
        (stringBuffer.append self.STACK_TRACE)
        (if (is-not exception self.nullUtil.NULL_OBJECT)
          (stringBuffer.append (self.exceptionUtil.getStackTrace exception))
          (stringBuffer.append self.stringUtil.NULL_STRING))
        (return (str stringBuffer)))
      (return (. (StringUtil.getInstance) EMPTY_STRING)))
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.java.exception.ExceptionUtil import ExceptionUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.time.TimeStampUtil import TimeStampUtil
(defn _LogFormatUtil_instance []
  (return (LogFormatUtil)))

(lazy_static LogFormatUtil "instance" _LogFormatUtil_instance)

