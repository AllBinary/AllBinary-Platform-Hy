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
(defclass PrintLicenseInitInfo []
  (setv #^ str PATH "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\")
  (defn __init__ [self options]
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.globals.PATH_GLOBALS [PATH_GLOBALS])
    (. (LicenseInitInfoUtil.getInstance) (setFilePath (+ PrintLicenseInitInfo.PATH (. (PATH_GLOBALS.getInstance) INIT_PATH))))
    None)
  (defn getLicenseInitInfo [self]
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.logic.io.file.FileFactory [FileFactory])
    (setv licenseInitInfoUtil (LicenseInitInfoUtil.getInstance))
    (if (. (FileFactory.getInstance) (isFile (licenseInitInfoUtil.getFilePath)))
      (return (licenseInitInfoUtil.read))
      (do
        (print (+ "No Licence File at: " (str (licenseInitInfoUtil.getFilePath))))
        (return (LicenseInitInfo))))
    None)
  (defn printInitInfo [self]
    (import org.allbinary.business.init.LicenseInitInfo [LicenseInitInfo])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv licenseInitInfo (self.getLicenseInitInfo))
      (print (+ "License ID: " (str (licenseInitInfo.getLicenseId))))
      (setv list_ (licenseInitInfo.getServerList))
      (setv size (list_.size))
      (for [index (range 0 size)]
        (print (+ "Lic Serv: " (str (list_.get index)))))
      (except [e Exception]
        (print (+ "Error: " (str e)) :end "")
        (traceback.print_exception e)))
    None)
  (defn [staticmethod] main [args]
    (setv initInfo (PrintLicenseInitInfo args))
    (initInfo.printInitInfo)
    None))

; from org.allbinary.business.init.LicenseInitInfo import LicenseInitInfo
; from org.allbinary.business.init.LicenseInitInfoUtil import LicenseInitInfoUtil
; from org.allbinary.logic.io.file.FileFactory import FileFactory
; from org.allbinary.globals.PATH_GLOBALS import PATH_GLOBALS
; from org.allbinary.util.BasicArrayList import BasicArrayList

