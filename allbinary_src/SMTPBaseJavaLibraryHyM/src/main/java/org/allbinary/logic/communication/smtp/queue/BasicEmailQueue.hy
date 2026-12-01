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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.util.queue.BasicQueue [BasicQueue])
(import org.allbinary.logic.communication.smtp.queue.EmailQueueInterface [EmailQueueInterface])
(defclass [java_inherited_overloads] BasicEmailQueue [#* (java_bases BasicQueue EmailQueueInterface)]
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
    (with [BasicEmailQueue._lock]
      (return (BasicEmailQueue._getInstance_unlocked)))
    None)
  (defn [staticmethod] _getInstance_unlocked []
    (when (is BasicEmailQueue.basicEmailQueue None)
      (setv BasicEmailQueue.basicEmailQueue (BasicEmailQueue)))
    (return BasicEmailQueue.basicEmailQueue))
  (defn offer [self emailInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_offer_unlocked") (__get__ self __class__)) emailInterface)))
    None)
  (defn _offer_unlocked [self emailInterface]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (self.offer emailInterface)
    (self.post emailInterface)
    (return True))
  (defn remove_j1 [self emailInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_remove_j1_unlocked") (__get__ self __class__)) emailInterface)))
    None)
  (defn _remove_j1_unlocked [self emailInterface]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (self.remove emailInterface)
    None)
  (defn remove_j0 [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_remove_j0_unlocked") (__get__ self __class__)))))
    None)
  (defn _remove_j0_unlocked [self]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (return None))
  (defn remove [self #* args]
    (setv implementation (__class__.__dict__.get (+ "remove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (remove #* args))))
  (defn post [self emailInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_post_unlocked") (__get__ self __class__)) emailInterface)))
    None)
  (defn _post_unlocked [self emailInterface]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (when (self.send emailInterface)
      (self.remove emailInterface)
      (self.processAllUnsent))
    None)
  (defn processAllUnsent [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_processAllUnsent_unlocked") (__get__ self __class__)))))
    None)
  (defn _processAllUnsent_unlocked [self]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (setv size (self.queueVector.size))
    (for [index (range 0 size)]
      (setv emailInterface (self.queueVector.get index))
      (when (self.send emailInterface)
        (self.remove emailInterface)
        (self.processAllUnsent)))
    None)
  (defn send [self emailInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_send_unlocked") (__get__ self __class__)) emailInterface)))
    None)
  (defn _send_unlocked [self emailInterface]
    (import org.allbinary.logic.communication.smtp.EmailInterface [EmailInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
        (self.logUtil.putF (+ "Sending: " (str (emailInterface.log))) self "send"))
      (Transport.send (emailInterface.getMimeMessage))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
        (self.logUtil.putF (+ "Email Send Debug: " (str (emailInterface.getDebugInfo))) self "send"))
      (return True)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) EMAILLOGGING))
          (self.logUtil.put (+ "Failed Email Send Debug: " (str (emailInterface.getDebugInfo))) self "send" e))
        (return False)))
    None))

; from javax.mail.Transport import Transport
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.smtp.EmailInterface import EmailInterface
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _BasicEmailQueue_instance []
  (return (BasicEmailQueue)))

(lazy_static BasicEmailQueue "instance" _BasicEmailQueue_instance)

