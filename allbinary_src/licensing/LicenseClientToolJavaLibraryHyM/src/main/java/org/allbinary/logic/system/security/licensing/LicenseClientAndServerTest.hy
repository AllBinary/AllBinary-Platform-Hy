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
; package org.allbinary.logic.system.security.licensing
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import threading)
(defclass LicenseClientAndServerTest []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.vector (BasicArrayListD))
    None)
  (defn __init__ [self #^ (get list str) options]
    (import org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo [PrintLicenseInitInfo])
    (import org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo [PrintLicenseInitInfo])
    (import java.io.File [File])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (__class__._init_fields self)
    (. (LicenseInitInfoUtil.getInstance) (setFilePath (+ (if (is-not PrintLicenseInitInfo.PATH None) PrintLicenseInitInfo.PATH "null") (if (is-not (setx _js (. (PATH_GLOBALS.getInstance) INIT_PATH)) None) _js "null"))))
    (for [index (range 1 (len options))]
      (self.vector.add (get options index)))
    (when (< (len options) 2)
      (setv file (File (+ (if (is-not PrintLicenseInitInfo.PATH None) PrintLicenseInitInfo.PATH "null") "testlicenseservers.txt")))
      (setv reader (FileReader file))
      (setv lineNumberReader (LineNumberReader reader))
      (while (lineNumberReader.ready)
        (self.vector.add (lineNumberReader.readLine))))
    None)
  (defn test [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient [XmlRpcAbeLicenseRetrievalClient])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (with [(java_monitor self.lockObject)]
      (setv stringBuffer (StringMaker))
      (try
        (setv list_ (BasicArrayListD))
        (setv TESTING "Testing with new licence:<br/>")
        (setv PROCESSING "Processing: <br/>")
        (setv END "<br/>End<br/>")
        (setv RESULT "Test Result: ")
        (setv size (self.vector.size))
        (for [index (range 0 size)]
          (stringBuffer.append TESTING)
          (setv serverName (self.vector.get index))
          (try
            (setv licenseInitInfo (LicenseInitInfo))
            (licenseInitInfo.addServer serverName)
            (. (LicenseInitInfoUtil.getInstance) (write licenseInitInfo))
            (setv abeClientInformation (AbeClientInformationInterfaceFactory.getInstance))
            (setv xmlRpcAbeLicenseClient (XmlRpcAbeLicenseRetrievalClient abeClientInformation))
            (setv abeLicenseInterface (xmlRpcAbeLicenseClient.get None))
            (when (is-not abeLicenseInterface None)
              (stringBuffer.append PROCESSING)
              (stringBuffer.append (str abeLicenseInterface)))
            (stringBuffer.append END)
            (self.logUtil.putF (+ (if (is-not RESULT None) RESULT "null") (if (is-not (setx _js (str stringBuffer)) None) _js "null")) self "test")
            (stringBuffer.delete 0 (stringBuffer.length))
            (except [e Exception]
              (list_.add serverName)
              (self.logUtil.put (+ "Test Error: " (if (is-not (setx _js (str stringBuffer)) None) _js "null")) self "test" e))))
        (self.logUtil.putF (+ "Total Servers Failed: " (str (list_.size)) " Failed Servers: " (if (is-not (setx _js (str list_)) None) _js "null")) self "test")
        (except [e Exception]
          (self.logUtil.put (+ "Test Error: " (if (is-not (setx _js (str stringBuffer)) None) _js "null")) self "test" e))))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv licensingTest (LicenseClientAndServerTest args))
      (licensingTest.test)
      (except [e Exception]
        (setv logUtil (LogUtil.getInstance))
        (logUtil.put (. (CommonStrings.getInstance) EXCEPTION) "main()" "main()" e)))
    None))

; from java.io.File import File
; from java.io.FileReader import FileReader
; from java.io.LineNumberReader import LineNumberReader
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.business.init.LicenseInitInfo import LicenseInitInfo
; from org.allbinary.business.init.LicenseInitInfoUtil import LicenseInitInfoUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient import XmlRpcAbeLicenseRetrievalClient
; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.FileReader [FileReader])

