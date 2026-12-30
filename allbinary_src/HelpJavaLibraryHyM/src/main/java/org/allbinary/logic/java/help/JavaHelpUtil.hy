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
; package org.allbinary.logic.java.help
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass JavaHelpUtil []
  (setv #^ JavaHelpUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.point (Point 0 0))
    (setv self.dimension (Dimension 640 480))
    (setv self.contextSensitiveHelpActionEvent (ActionEvent (JLabel) ActionEvent.ACTION_FIRST None))
    (setv self.commonStrings (CommonStrings.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return JavaHelpUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getHelpSet_j1_1 [self #^ str filePath]
    (import java.io.File [File])
    (import java.net.URL [URL])
    (try
      (setv helpSetURI (. (File filePath) (toURI)))
      (setv helpSetURL (helpSetURI.toURL))
      (return ((if (= (. (type self) __name__) "JavaHelpUtil") (getattr self "getHelpSet_j1_2" self.getHelpSet) self.getHelpSet) helpSetURL))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION (JavaHelpUtil.getInstance) "set" e)
        (return None)))
    None)
  (defn getHelpSet_j1_2 [self #^ URL url]
    (import java.net.URL [URL])
    (try
      (return (HelpSet None url))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION (JavaHelpUtil.getInstance) "set" e)
        (return None)))
    None)
  (defn getHelpSet [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) str)))
      (return ((. (get __class__.__dict__ "getHelpSet_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getHelpSet_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getHelpSet_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getHelpSet #* args))))
  (defn show [self #^ HelpSet helpSet]
    (try
      (setv helpBroker (helpSet.createHelpBroker))
      (helpBroker.setLocation self.point)
      (helpBroker.setSize self.dimension)
      (. (CSH.DisplayHelpFromSource helpBroker) (actionPerformed self.contextSensitiveHelpActionEvent))
      (self.logUtil.putF "CSH Action" (JavaHelpUtil.getInstance) "show")
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION (JavaHelpUtil.getInstance) "show" e)))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (try
      (setv javaHelpUtil (JavaHelpUtil.getInstance))
      (javaHelpUtil.show ((if (= (. (type javaHelpUtil) __name__) "JavaHelpUtil") (getattr javaHelpUtil "getHelpSet_j1_1" javaHelpUtil.getHelpSet) javaHelpUtil.getHelpSet) "G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))
      (except [e Exception]
        None))
    None))

; from java.awt.Point import Point
; from java.awt.Dimension import Dimension
; from java.awt.event.ActionEvent import ActionEvent
; from java.io.File import File
; from java.net.URI import URI
; from java.net.URL import URL
; from javax.help.CSH import CSH
; from javax.help.HelpBroker import HelpBroker
; from javax.help.HelpSet import HelpSet
; from javax.swing.JLabel import JLabel
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _JavaHelpUtil_instance []
  (return (JavaHelpUtil)))

(lazy_static JavaHelpUtil "instance" _JavaHelpUtil_instance)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.net.URI [URI])

