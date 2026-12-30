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
; package org.allbinary.logic.communication.smtp.queue
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.util.queue.BasicQueue [BasicQueue])
(import org.allbinary.logic.communication.smtp.queue.EmailQueueInterface [EmailQueueInterface])
(defclass [java_inherited_overloads] BasicEmailQueue [#* (java_bases BasicQueue EmailQueueInterface)]
  (setv #^ SynchObject CLASS_LOCK_OBJECT None)
  (setv #^ BasicEmailQueue instance None)
  (setv #^ BasicEmailQueue basicEmailQueue None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (with [(java_monitor BasicEmailQueue.CLASS_LOCK_OBJECT)]
      (when (is BasicEmailQueue.basicEmailQueue None)
        (setv BasicEmailQueue.basicEmailQueue (BasicEmailQueue)))
      (return BasicEmailQueue.basicEmailQueue))
    None)
  (defn offer [self #^ EmailInterface emailInterface]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (with [(java_monitor self.lockObject)]
      ((getattr self "offer_jsig_object" self.offer) emailInterface)
      (self.post emailInterface)
      (return True))
    None)
  (defn remove_j1 [self #^ EmailInterface emailInterface]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (with [(java_monitor self.lockObject)]
      (self.remove emailInterface))
    None)
  (defn remove_j0 [self]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (with [(java_monitor self.lockObject)]
      (return None))
    None)
  (defn remove [self #* args]
    (setv implementation (__class__.__dict__.get (+ "remove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (remove #* args))))
  (defn post [self #^ EmailInterface emailInterface]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (with [(java_monitor self.lockObject)]
      (when (self.send emailInterface)
        ((if (= (. (type self) __name__) "BasicEmailQueue") (getattr self "remove_j1" self.remove) self.remove) emailInterface)
        (self.processAllUnsent)))
    None)
  (defn processAllUnsent [self]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (with [(java_monitor self.lockObject)]
      (setv size (self.queueVector.size))
      (for [index (range 0 size)]
        (setv emailInterface (self.queueVector.get index))
        (when (self.send emailInterface)
          ((if (= (. (type self) __name__) "BasicEmailQueue") (getattr self "remove_j1" self.remove) self.remove) emailInterface)
          (self.processAllUnsent))))
    None)
  (defn send [self #^ EmailInterface emailInterface]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (with [(java_monitor self.lockObject)]
      (try
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
          (self.logUtil.putF (+ "Sending: " (if (is-not (setx _js (emailInterface.log)) None) _js "null")) self "send"))
        (Transport.send (emailInterface.getMimeMessage))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
          (self.logUtil.putF (+ "Email Send Debug: " (if (is-not (setx _js (emailInterface.getDebugInfo)) None) _js "null")) self "send"))
        (return True)
        (except [e Exception]
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
            (self.logUtil.put (+ "Failed Email Send Debug: " (if (is-not (setx _js (emailInterface.getDebugInfo)) None) _js "null")) self "send" e))
          (return False))))
    None))

; from javax.mail.Transport import Transport
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.EmailInterface import EmailInterface
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.thread.SynchObject import SynchObject
(defn _BasicEmailQueue_CLASS_LOCK_OBJECT []
  (import org.allbinary.thread.SynchObject [SynchObject])
  (return (SynchObject)))

(lazy_static BasicEmailQueue "CLASS_LOCK_OBJECT" _BasicEmailQueue_CLASS_LOCK_OBJECT)
(defn _BasicEmailQueue_instance []
  (return (BasicEmailQueue)))

(lazy_static BasicEmailQueue "instance" _BasicEmailQueue_instance)

