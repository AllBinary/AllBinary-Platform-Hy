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
; package org.allbinary.bundle.logic.system.loader
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass CryptService []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.AbCryptUtil [AbCryptUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.abCryptUtil (AbCryptUtil.getInstance))
    None)
  (defn __init__ [self]
    (import org.allbinary.globals.Globals [Globals])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (__class__._init_fields self)
    (. (Globals.getInstance) (init (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (getSystemClassLoader)) "./"))
    (self.logUtil.putF (+ "Set Globals: " (if (is-not (setx _js (URLGLOBALS.getWebappPath)) None) _js "null")) self self.commonStrings.CONSTRUCTOR)
    None)
  (defn getDecryptedInputStream [self #^ AbeClientInformationInterface abeClientInformation #^ str name #^ InputStream inputStream]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.logic.system.security.AbKeys [AbKeys])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (try
      (setv key (. (AbKeys.getInstance) (getKey abeClientInformation name)))
      (setv decrypted (self.abCryptUtil.decrypt inputStream key))
      (return (ByteArrayInputStream decrypted))
      (except [e LicensingException]
        (self.showLicenseDialog abeClientInformation e))
      (except [e Exception]
        (self.showLicenseDialog abeClientInformation e)))
    (return None))
  (defn showLicenseDialog [self #^ AbeClientInformationInterface abeClientInformation #^ Exception e]
    (import org.allbinary.gui.dialog.BasicTextJDialog [BasicTextJDialog])
    (import org.allbinary.gui.dialog.ExitCloseListener [ExitCloseListener])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.AbeLicenseInterface [AbeLicenseInterface])
    (import org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory [AbeLicenseInterfaceFactory])
    (import org.allbinary.logic.system.security.licensing.AbeNoLicense [AbeNoLicense])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (try
      (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e)
      (setv basicTextJDialog (BasicTextJDialog (str e)))
      (try
        (setv abeLicenseInterface (. (AbeLicenseInterfaceFactory.getInstance) (getLicenseInstance abeClientInformation)))
        (when (is-not abeLicenseInterface (AbeNoLicense.getInstance))
          (when (java_predicate abeLicenseInterface "isValid")
            (basicTextJDialog.setText "Subscription Invalid")))
        (except [e2 LicensingException]
          (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e2)))
      (basicTextJDialog.addCloseListener (ExitCloseListener))
      (basicTextJDialog.setVisible True)
      (except [e3 Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.INIT e3)))
    None))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.InputStream import InputStream
; from org.allbinary.globals.Globals import Globals
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.gui.dialog.BasicTextJDialog import BasicTextJDialog
; from org.allbinary.gui.dialog.ExitCloseListener import ExitCloseListener
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.AbCryptUtil import AbCryptUtil
; from org.allbinary.logic.system.security.AbKeys import AbKeys
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.AbeLicenseInterface import AbeLicenseInterface
; from org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory import AbeLicenseInterfaceFactory
; from org.allbinary.logic.system.security.licensing.AbeNoLicense import AbeNoLicense
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.string.CommonStrings import CommonStrings

