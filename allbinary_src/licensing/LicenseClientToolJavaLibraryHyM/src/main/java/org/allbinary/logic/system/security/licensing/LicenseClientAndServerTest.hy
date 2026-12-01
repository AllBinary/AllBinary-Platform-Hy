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
(import threading)
(defclass LicenseClientAndServerTest []
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.vector (BasicArrayListD))
    None)
  (defn __init__ [self options]
    (import org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo [PrintLicenseInitInfo])
    (import org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo [PrintLicenseInitInfo])
    (import java.io.File [File])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (__class__._init_fields self)
    (. (LicenseInitInfoUtil.getInstance) (setFilePath (+ PrintLicenseInitInfo.PATH (. (PATH_GLOBALS.getInstance) INIT_PATH))))
    (for [index (range 1 (len options))]
      (self.vector.add (get options index)))
    (when (< (len options) 2)
      (setv file (File (+ (str PrintLicenseInitInfo.PATH) "testlicenseservers.txt")))
      (setv reader (FileReader file))
      (setv lineNumberReader (LineNumberReader reader))
      (while (lineNumberReader.ready)
        (self.vector.add (lineNumberReader.readLine))))
    None)
  (defn test [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_test_unlocked") (__get__ self __class__)))))
    None)
  (defn _test_unlocked [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.logic.system.security.licensing.client.XmlRpcAbeLicenseRetrievalClient [XmlRpcAbeLicenseRetrievalClient])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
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
          (self.logUtil.putF (+ RESULT (str stringBuffer)) self "test")
          (stringBuffer.delete 0 (stringBuffer.length))
          (except [e Exception]
            (list_.add serverName)
            (self.logUtil.put (+ "Test Error: " (str stringBuffer)) self "test" e))))
      (self.logUtil.putF (+ "Total Servers Failed: " (str (list_.size)) " Failed Servers: " (str list_)) self "test")
      (except [e Exception]
        (self.logUtil.put (+ "Test Error: " (str stringBuffer)) self "test" e)))
    None)
  (defn [staticmethod] main [args]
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
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.FileReader [FileReader])

