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
; package org.allbinary.logic.communication.smtp.event.handler
(import __future__ [annotations])
(import threading)
(defclass UserEmailEventHandler []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (when (not-in "emailVector" (vars self))
      (setv self.emailVector None))
    (when (not-in "emailInfo" (vars self))
      (setv self.emailInfo None))
    (when (not-in "userEmailEventNameData" (vars self))
      (setv self.userEmailEventNameData None))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.emailVector (BasicArrayListD))
    None)
  (defn receiveEmailInfo [self userEmailEventNameData emailInfo]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_receiveEmailInfo_unlocked") (__get__ self __class__)) userEmailEventNameData emailInfo)))
    None)
  (defn _receiveEmailInfo_unlocked [self userEmailEventNameData emailInfo]
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventNameData [UserEmailEventNameData])
    (import org.allbinary.logic.communication.smtp.info.EmailInfo [EmailInfo])
    (setv self.userEmailEventNameData userEmailEventNameData)
    (setv self.emailInfo emailInfo)
    (self.fireEmailEvent)
    None)
  (defn addListener_j1_1 [self vector]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addListener_j1_1_unlocked") (__get__ self __class__)) vector)))
    None)
  (defn _addListener_j1_1_unlocked [self vector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface [UserEmailEventListenerInterface])
    (setv size (vector.size))
    (for [index (range 0 size)]
      (setv userEmailEventListenerInterface (vector.get index))
      (self.addListener userEmailEventListenerInterface))
    None)
  (defn addListener_j1_2 [self emailEventListenerInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addListener_j1_2_unlocked") (__get__ self __class__)) emailEventListenerInterface)))
    None)
  (defn _addListener_j1_2_unlocked [self emailEventListenerInterface]
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface [UserEmailEventListenerInterface])
    (self.emailVector.add emailEventListenerInterface)
    None)
  (defn addListener [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "BasicArrayList")))))
      (return ((. (get __class__.__dict__ "addListener_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "addListener_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "addListener_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (addListener #* args))))
  (defn removeListener [self emailEventListenerInterface]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removeListener_unlocked") (__get__ self __class__)) emailEventListenerInterface)))
    None)
  (defn _removeListener_unlocked [self emailEventListenerInterface]
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface [UserEmailEventListenerInterface])
    (self.emailVector.remove emailEventListenerInterface)
    None)
  (defn fireEmailEvent [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_fireEmailEvent_unlocked") (__get__ self __class__)))))
    None)
  (defn _fireEmailEvent_unlocked [self]
    (import org.allbinary.logic.communication.smtp.event.EmailEvent [EmailEvent])
    (import org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface [UserEmailEventListenerInterface])
    (setv emailEvent (EmailEvent self self.userEmailEventNameData self.emailInfo 0))
    (setv size (self.emailVector.size))
    (for [index (range 0 size)]
      (setv emailEventListenerInterface (self.emailVector.get index))
      (emailEventListenerInterface.onEmailSendRequest emailEvent))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.smtp.event.EmailEvent import EmailEvent
; from org.allbinary.logic.communication.smtp.event.UserEmailEventListenerInterface import UserEmailEventListenerInterface
; from org.allbinary.logic.communication.smtp.event.UserEmailEventNameData import UserEmailEventNameData
; from org.allbinary.logic.communication.smtp.info.EmailInfo import EmailInfo

