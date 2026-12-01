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
(import java.lang.System [System])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GuiLog []
  (setv #^ GuiLog instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logFormatUtil (LogFormatUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return GuiLog.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn showDialog [self msg]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_showDialog_unlocked") (__get__ self __class__)) msg)))
    None)
  (defn _showDialog_unlocked [self msg]
    (setv error (JDialog))
    (setv size (* (len msg) 9))
    (setv x size)
    (when (> x 550)
      (setv x 550))
    (. (error.getContentPane) (setLayout (GridLayout 1 1)))
    (cond
      (> size 255)
        (do
          (setv y 550)
          (error.setSize x y)
          (. (error.getContentPane) (add (JScrollPane (JTextArea msg)))))
      (> size 0)
        (do
          (setv y 50)
          (error.setSize x y)
          (. (error.getContentPane) (add (JScrollPane (JLabel msg))))))
    (error.show)
    None)
  (defn put_j3_1 [self specialMessage anyType functionName]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_put_j3_1_unlocked") (__get__ self __class__)) specialMessage anyType functionName)))
    None)
  (defn _put_j3_1_unlocked [self specialMessage anyType functionName]
    (return (self.put specialMessage anyType functionName None)))
  (defn put_j4_1 [self specialMessage anyType functionName exception]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_put_j4_1_unlocked") (__get__ self __class__)) specialMessage anyType functionName exception)))
    None)
  (defn _put_j4_1_unlocked [self specialMessage anyType functionName exception]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (setv data (self.logFormatUtil.get specialMessage (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))) functionName exception))
      (self.showDialog data)
      (print data)
      (return data)
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self "put" e)
        (return "Logging Error")))
    None)
  (defn put_j3_2 [self specialMessage className functionName]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_put_j3_2_unlocked") (__get__ self __class__)) specialMessage className functionName)))
    None)
  (defn _put_j3_2_unlocked [self specialMessage className functionName]
    (return (self.put specialMessage className functionName None)))
  (defn put_j4_2 [self specialMessage className functionName exception]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_put_j4_2_unlocked") (__get__ self __class__)) specialMessage className functionName exception)))
    None)
  (defn _put_j4_2_unlocked [self specialMessage className functionName exception]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (try
      (setv data (self.logFormatUtil.get specialMessage className functionName exception))
      (self.showDialog data)
      (print data)
      (return data)
      (except [e Exception]
        (PreLogUtil.putOE self.commonStrings.EXCEPTION self "put" e)
        (return "Logging Error")))
    None)
  (defn put [self #* args]
    (when (and (= (len args) 3) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 2) None) (isinstance (get args 2) str)))
      (return ((. (get __class__.__dict__ "put_j3_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 4) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 2) None) (isinstance (get args 2) str)) (not (isinstance (get args 3) #(str list int float))))
      (return ((. (get __class__.__dict__ "put_j4_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "put_j3_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 4)
      (return ((. (get __class__.__dict__ "put_j4_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "put_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (put #* args)))))

; from java.awt.GridLayout import GridLayout
; from javax.swing.JDialog import JDialog
; from org.allbinary.string.CommonStrings import CommonStrings
; from javax.swing.JLabel import JLabel
; from javax.swing.JScrollPane import JScrollPane
; from javax.swing.JTextArea import JTextArea
(import org.allbinary.logic.communication.log.LogFormatUtil [LogFormatUtil])
(defn _GuiLog_instance []
  (return (GuiLog)))

(lazy_static GuiLog "instance" _GuiLog_instance)

