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
; package org.allbinary.logic.visual.transform.info
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TransformInfoObjectFactory []
  (setv #^ TransformInfoObjectFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return TransformInfoObjectFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j2 [self abeClientInformation transformInfoInterface]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.loader.AbeFactory [AbeFactory])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.putF (+ "Creating View: " (transformInfoInterface.getName)) self commonStrings.GET_INSTANCE))
      (setv params (* [None] 1))
      (setv classes (* [None] 1))
      (setv (get classes 0) TransformInfoInterface)
      (setv (get params 0) transformInfoInterface)
      (setv anyType (. (AbeFactory.getInstance) (getInstance abeClientInformation (transformInfoInterface.getObjectFile) classes params)))
      (when (is anyType None)
        (if (is-not transformInfoInterface None)
          (do
            (setv stringBuffer (StringMaker))
            (stringBuffer.append "\nNo Such View Name: ")
            (stringBuffer.append (transformInfoInterface.getName))
            (stringBuffer.append "\nNo Such View Object: ")
            (stringBuffer.append (transformInfoInterface.getObjectFile))
            (raise (Exception (str stringBuffer))))
          (raise (Exception "No Such View Object since transformInfo is null"))))
      (return anyType)
      (except [e LicensingException]
        (setv error "Failed To Get Instance: ")
        (when (is-not transformInfoInterface None)
          (setv error (+ error (transformInfoInterface.getName))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put error self commonStrings.GET_INSTANCE e))
        (raise e))
      (except [e Exception]
        (setv error "Failed To Get Instance: ")
        (when (is-not transformInfoInterface None)
          (setv error (+ error (transformInfoInterface.getName))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv commonStrings (CommonStrings.getInstance))
          (self.logUtil.put error self commonStrings.GET_INSTANCE e))
        (raise e)))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.loader.AbeFactory import AbeFactory
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.logic.visual.transform.TransformInterface import TransformInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TransformInfoObjectFactory_instance []
  (return (TransformInfoObjectFactory)))

(lazy_static TransformInfoObjectFactory "instance" _TransformInfoObjectFactory_instance)

