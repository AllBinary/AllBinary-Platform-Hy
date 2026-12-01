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
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass EmailQueueFactory []
  (setv #^ EmailQueueInterface emailQueueInterface None)
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance []
    (return EmailQueueFactory.emailQueueInterface)))

(defn _EmailQueueFactory_emailQueueInterface []
  (import org.allbinary.logic.communication.smtp.queue.BasicEmailQueue [BasicEmailQueue])
  (return (BasicEmailQueue.getInstance)))

(lazy_static EmailQueueFactory "emailQueueInterface" _EmailQueueFactory_emailQueueInterface)

