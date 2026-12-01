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
(import java.lang.System [System])
(import traceback)
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass SetLicenseInitInfo []
  (setv #^ BufferedReader stdinput None)
  (defn _init_fields [self]
    (setv self.vector (BasicArrayListD))
    None)
  (defn __init__ [self options]
    (import org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo [PrintLicenseInitInfo])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (__class__._init_fields self)
    (. (LicenseInitInfoUtil.getInstance) (setFilePath (+ PrintLicenseInitInfo.PATH (. (PATH_GLOBALS.getInstance) INIT_PATH))))
    (for [index (range 1 (len options))]
      (self.vector.add (get options index)))
    None)
  (defn getLicenseInitInfo [self]
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.logic.io.file.FileFactory [FileFactory])
    (setv licenseInitInfoUtil (LicenseInitInfoUtil.getInstance))
    (if (. (FileFactory.getInstance) (isFile licenseInitInfoUtil.INITFILENAME))
      (return (licenseInitInfoUtil.read))
      (return (LicenseInitInfo)))
    None)
  (defn createNewLicenseInitInfo [self licenceServerVector]
    (import org.allbinary.logic.system.security.licensing.PrintLicenseInitInfo [PrintLicenseInitInfo])
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import java.io.File [File])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (when (is licenceServerVector None)
        (raise (Exception "null BasicArrayList Passed - Just Make Empty if you want")))
      (setv licenseInitInfo (self.getLicenseInitInfo))
      (print "License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php")
      (licenseInitInfo.clearServers)
      (setv file (File (+ (str PrintLicenseInitInfo.PATH) "licenseservers.txt")))
      (setv reader (FileReader file))
      (setv lineNumberReader (LineNumberReader reader))
      (while (lineNumberReader.ready)
        (licenseInitInfo.addServer (lineNumberReader.readLine)))
      (. (LicenseInitInfoUtil.getInstance) (write licenseInitInfo))
      (. (LicenseInitInfoUtil.getInstance) (read))
      (except [e Exception]
        (print (+ "Error: " (str e)) :end "")
        (traceback.print_exception e)))
    None)
  (defn [staticmethod] main [args]
    (setv initInfo (SetLicenseInitInfo args))
    (initInfo.createNewLicenseInitInfo (BasicArrayListD))
    None))

; from java.io.BufferedReader import BufferedReader
; from java.io.InputStreamReader import InputStreamReader
; from org.allbinary.business.init.LicenseInitInfo import LicenseInitInfo
; from org.allbinary.business.init.LicenseInitInfoUtil import LicenseInitInfoUtil
; from org.allbinary.logic.io.file.FileFactory import FileFactory
; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from java.io.File import File
; from java.io.FileReader import FileReader
; from java.io.LineNumberReader import LineNumberReader
; from org.allbinary.util.BasicArrayList import BasicArrayList
(defn _SetLicenseInitInfo_stdinput []
  (import java.io.BufferedReader [BufferedReader])
  (import java.io.InputStreamReader [InputStreamReader])
  (return (BufferedReader (InputStreamReader System.in_))))

(lazy_static SetLicenseInitInfo "stdinput" _SetLicenseInitInfo_stdinput)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.FileReader [FileReader])

