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
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass GuiLog []
  (setv #^ GuiLog instance None)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.lockObject (object))
    (setv self.logFormatUtil (LogFormatUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return GuiLog.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn showDialog [self #^ str msg]
    (with [(java_monitor self.lockObject)]
      (setv error (JDialog))
      (setv size (if (and (<= (setx _jw (* (len msg) 9)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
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
      (error.show))
    None)
  (defn put_j3_1 [self #^ str specialMessage #^ object anyType #^ str functionName]
    (with [(java_monitor self.lockObject)]
      (return ((if (= (. (type self) __name__) "GuiLog") (getattr self "put_j4_1" self.put) self.put) specialMessage anyType functionName None)))
    None)
  (defn put_j4_1 [self #^ str specialMessage #^ object anyType #^ str functionName #^ Exception exception]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (with [(java_monitor self.lockObject)]
      (try
        (setv data (self.logFormatUtil.get specialMessage (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type anyType))) functionName exception))
        (self.showDialog data)
        (print (if (is-not data None) data "null"))
        (return data)
        (except [e Exception]
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "put" e)
          (return "Logging Error"))))
    None)
  (defn put_j3_2 [self #^ str specialMessage #^ str className #^ str functionName]
    (with [(java_monitor self.lockObject)]
      (return ((if (= (. (type self) __name__) "GuiLog") (getattr self "put_j4_2" self.put) self.put) specialMessage className functionName None)))
    None)
  (defn put_j4_2 [self #^ str specialMessage #^ str className #^ str functionName #^ Exception exception]
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (with [(java_monitor self.lockObject)]
      (try
        (setv data (self.logFormatUtil.get specialMessage className functionName exception))
        (self.showDialog data)
        (print (if (is-not data None) data "null"))
        (return data)
        (except [e Exception]
          (PreLogUtil.putOE self.commonStrings.EXCEPTION self "put" e)
          (return "Logging Error"))))
    None)
  (defn put [self #* args]
    (when (and (= (len args) 3) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (isinstance (get args 2) str)))
      (return ((. (get __class__.__dict__ "put_j3_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "put_j3_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 4) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (isinstance (get args 2) str)) (not (isinstance (get args 3) #(str list int float))))
      (return ((. (get __class__.__dict__ "put_j4_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 4)
      (return ((. (get __class__.__dict__ "put_j4_1") (__get__ self __class__)) #* args)))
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

