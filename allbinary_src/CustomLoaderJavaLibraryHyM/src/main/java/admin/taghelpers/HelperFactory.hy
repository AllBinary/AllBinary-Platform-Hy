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
; package admin.taghelpers
(import __future__ [annotations])
(defclass HelperFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance_j5_1 [abeClientInformation factoryName className hashMap httpServletRequest]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (setv params (* [None] 2))
      (setv classes (* [None] 2))
      (setv abeFactory (AbeFactory.getInstance))
      (setv (get classes 0) (type hashMap))
      (setv (get classes 1) (abeFactory.getClass abeClientInformation "javax.servlet.http.HttpServletRequest"))
      (setv (get params 0) hashMap)
      (setv (get params 1) httpServletRequest)
      (setv anyType (abeFactory.getInstance abeClientInformation className classes params))
      (return anyType)
      (except [e LicensingException]
        (setv error (+ "Failed To Get Instance Args: HashMap=" (str hashMap) " HttpServletRequest=" (str httpServletRequest)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (logUtil.put error (+ factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (raise e))
      (except [e Exception]
        (setv error "Failed To Get Instance")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (logUtil.put error (+ factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (return None)))
    None)
  (defn [staticmethod] getInstance_j5_2 [abeClientInformation factoryName className hashMap pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (setv params (* [None] 2))
      (setv classes (* [None] 2))
      (setv abeFactory (AbeFactory.getInstance))
      (setv (get classes 0) (type hashMap))
      (setv (get classes 1) (abeFactory.getClass abeClientInformation "javax.servlet.jsp.PageContext"))
      (setv (get params 0) hashMap)
      (setv (get params 1) pageContext)
      (setv anyType (abeFactory.getInstance abeClientInformation className classes params))
      (return anyType)
      (except [e LicensingException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv error (+ "Failed To Get Instance Args: HashMap=" (str hashMap) " PageContext=" (str pageContext)))
          (logUtil.put error (+ factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION (+ factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (return None)))
    None)
  (defn [staticmethod] getInstance_j6 [abeClientInformation factoryName className hashMap specialhashMap pageContext]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (setv params (* [None] 3))
      (setv classes (* [None] 3))
      (setv abeFactory (AbeFactory.getInstance))
      (setv (get classes 0) (type hashMap))
      (setv (get classes 1) (type specialhashMap))
      (setv (get classes 2) (abeFactory.getClass abeClientInformation "javax.servlet.jsp.PageContext"))
      (setv (get params 0) hashMap)
      (setv (get params 1) specialhashMap)
      (setv (get params 2) pageContext)
      (setv anyType (abeFactory.getInstance abeClientInformation className classes params))
      (return anyType)
      (except [e LicensingException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv error (+ "Failed To Get Instance Args: HashMap=" (str hashMap) " PageContext=" (str pageContext)))
          (logUtil.put error (+ factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION (+ factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (return None)))
    None)
  (defn [staticmethod] getInstance_j3 [abeClientInformation factoryName className]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv logUtil (LogUtil.getInstance))
    (try
      (setv anyType (. (AbeFactory.getInstance) (getInstance abeClientInformation className)))
      (return anyType)
      (except [e LicensingException]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION (+ factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION (+ factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (return None)))
    None)
  (defn [staticmethod] getInstance [#* args]
    (when (and (= (len args) 5) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbeClientInformationInterface")))) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (isinstance (get args 2) str)) (not (isinstance (get args 3) #(str list int float))) (or (is (get args 4) None) (any (gfor base (. (type (get args 4)) __mro__) (= base.__name__ "HttpServletRequest")))))
      (return (HelperFactory.getInstance_j5_1 #* args)))
    (when (= (len args) 5)
      (return (HelperFactory.getInstance_j5_2 #* args)))
    (return ((getattr HelperFactory (+ "getInstance_j" (str (len args)))) #* args))))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.loader.AbeFactory import AbeFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

