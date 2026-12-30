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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass HelperFactory []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance_j5_1 [#^ AbeClientInformationInterface abeClientInformation #^ str factoryName #^ str className #^ HashMap hashMap #^ HttpServletRequest httpServletRequest]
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
        (setv error (+ "Failed To Get Instance Args: HashMap=" (if (is-not (setx _js (str hashMap)) None) _js "null") " HttpServletRequest=" (java_str httpServletRequest)))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (logUtil.put error (+ (if (is-not factoryName None) factoryName "null") "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (raise e))
      (except [e Exception]
        (setv error "Failed To Get Instance")
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (logUtil.put error (+ (if (is-not factoryName None) factoryName "null") "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (return None)))
    None)
  (defn [staticmethod] getInstance_j5_2 [#^ AbeClientInformationInterface abeClientInformation #^ str factoryName #^ str className #^ HashMap hashMap #^ PageContext pageContext]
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
          (setv error (+ "Failed To Get Instance Args: HashMap=" (if (is-not (setx _js (str hashMap)) None) _js "null") " PageContext=" (java_str pageContext)))
          (logUtil.put error (+ (if (is-not factoryName None) factoryName "null") "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION (+ (if (is-not factoryName None) factoryName "null") "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (return None)))
    None)
  (defn [staticmethod] getInstance_j6 [#^ AbeClientInformationInterface abeClientInformation #^ str factoryName #^ str className #^ HashMap hashMap #^ HashMap specialhashMap #^ PageContext pageContext]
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
          (setv error (+ "Failed To Get Instance Args: HashMap=" (if (is-not (setx _js (str hashMap)) None) _js "null") " PageContext=" (java_str pageContext)))
          (logUtil.put error (+ (if (is-not factoryName None) factoryName "null") "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION (+ (if (is-not factoryName None) factoryName "null") "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (return None)))
    None)
  (defn [staticmethod] getInstance_j3 [#^ AbeClientInformationInterface abeClientInformation #^ str factoryName #^ str className]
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
          (logUtil.put commonStrings.EXCEPTION (+ (if (is-not factoryName None) factoryName "null") "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (raise e))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (logUtil.put commonStrings.EXCEPTION (+ (if (is-not factoryName None) factoryName "null") "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" e))
        (return None)))
    None)
  (defn [staticmethod] getInstance [#* args]
    (when (and (= (len args) 5) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbeClientInformationInterface")))) (or (is (get args 1) None) (isinstance (get args 1) str)) (or (is (get args 2) None) (isinstance (get args 2) str)) (or (is (get args 3) None) (any (gfor base (. (type (get args 3)) __mro__) (= base.__name__ "HashMap")))) (or (is (get args 4) None) (any (gfor base (. (type (get args 4)) __mro__) (= base.__name__ "HttpServletRequest")))))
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

