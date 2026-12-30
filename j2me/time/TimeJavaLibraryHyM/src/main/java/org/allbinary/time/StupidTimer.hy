; Generated Code Do Not Modify
; package org.allbinary.time
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(defclass StupidTimer []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.NullUtil [NullUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.ThreadObjectUtil [ThreadObjectUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.nullUtil (NullUtil.getInstance))
    (setv self.threadObjectUtil (ThreadObjectUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn visitBool [self #^ Visitor visitorInterface]
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (setv result (visitorInterface.visit self.nullUtil.NULL_OBJECT))
    (setv result2 result)
    (return result2))
  (defn visit [self #^ Visitor visitorInterface #^ TimeDelayHelper timeDelayHelper]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (setv tookTooLong False)
    (setv WAITING_FOR "Waiting for: ")
    (PreLogUtil.put (str (. (StringMaker) (append WAITING_FOR) (append (. (StringUtil.getInstance) (toString visitorInterface))))) self self.commonStrings.VISIT)
    (setv index 0)
    (while (self.visitBool visitorInterface)
      (when (= (if (>= index 0) (% index 10) (- (% (- index) 10))) 0)
        (PreLogUtil.put (str (. (StringMaker) (append WAITING_FOR) (appendint index))) self self.commonStrings.VISIT))
      (setv index (if (!= index 2147483647) (+ index 1) (- 2147483648)))
      (with [(java_monitor self)]
        (self.threadObjectUtil.waitObjectFor self 1800))
      (when (java_predicate timeDelayHelper "isTimeTNT")
        (setv tookTooLong True)
        (break)))
    (if tookTooLong
      (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.VISIT (Exception (str (. (StringMaker) (append "Took Too Long: ") (append (. (StringUtil.getInstance) (toString visitorInterface)))))))
      (PreLogUtil.put (str timeDelayHelper) self self.commonStrings.VISIT))
    None)
  (defn stopWaiting [self]
    (with [(java_monitor self)]
      (self.threadObjectUtil.notifyObject self))
    None))

; from org.allbinary.logic.NullUtil import NullUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.visitor.Visitor import Visitor
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.ThreadObjectUtil import ThreadObjectUtil

