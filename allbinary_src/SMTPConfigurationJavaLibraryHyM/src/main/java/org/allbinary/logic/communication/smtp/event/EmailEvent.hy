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
; package org.allbinary.logic.communication.smtp.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.util.EventObject [EventObject])
(defclass [java_inherited_overloads] EmailEvent [EventObject]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "emailInfo" None))
    (. (vars self) (setdefault "userEmailEventNameData" None))
    (. (vars self) (setdefault "attempts" 0))
    None)
  (defn _init_fields [self]
    (when (not-in "emailInfo" (vars self))
      (setv self.emailInfo None))
    (when (not-in "userEmailEventNameData" (vars self))
      (setv self.userEmailEventNameData None))
    (when (not-in "attempts" (vars self))
      (setv self.attempts 0))
    None)
  (defn __init__ [self #^ object emailEventHandler #^ UserEmailEventNameData userEmailEventNameData #^ EmailInfo emailInfo #^ int attempts]
    (__class__._java_defaults self)
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (. (super) (__init__ emailEventHandler))
    (__class__._init_fields self)
    (setv self.userEmailEventNameData userEmailEventNameData)
    (setv self.emailInfo emailInfo)
    None)
  (defn getEmailInfo [self]
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (return self.emailInfo))
  (defn getAttempts [self]
    (return self.attempts))
  (defn setAttempts [self #^ int attempts]
    (setv self.attempts attempts)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "EmailEvent Log: \n")
    (stringBuffer.append "Event Name: ")
    (stringBuffer.append (str self.userEmailEventNameData))
    (stringBuffer.append (str (self.getEmailInfo)))
    (stringBuffer.append "\nNumber of Attempts: ")
    (stringBuffer.appendint (self.getAttempts))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.communication.smtp.info.EmailInfo import EmailInfo
; from org.allbinary.logic.string.StringMaker import StringMaker

