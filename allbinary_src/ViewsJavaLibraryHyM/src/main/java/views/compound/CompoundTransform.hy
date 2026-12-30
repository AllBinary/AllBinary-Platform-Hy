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
; package views.compound
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.transform.AbTransformer [AbTransformer])
(defclass [java_inherited_overloads] CompoundTransform [AbTransformer]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory [ServiceClientInformationInterfaceFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.abeClientInformation (ServiceClientInformationInterfaceFactory.getInstance))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import java.io.InputStream [InputStream])
    (import org.allbinary.data.tree.dom.BasicUriResolver [BasicUriResolver])
    (import org.allbinary.data.tree.dom.StoreUriResolver [StoreUriResolver])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import views.compound.objectConfig.CompoundContextTransformInfoObjectConfig [CompoundContextTransformInfoObjectConfig])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (self.setURIResolver (StoreUriResolver (self.getTransformInfoInterface) (self.getURIResolver)))
    (setv objectConfig (CompoundContextTransformInfoObjectConfig self.abeClientInformation (self.getTransformInfoInterface) (. (self.getTransformInfoInterface) (getObjectConfigInterface) (toXmlDoc))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "\nObjectConfig: \n" (if (is-not (setx _js (str objectConfig)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    (setv templateInputStream (objectConfig.createInputStream))
    (self.setInputStream templateInputStream)
    None))

; from java.io.InputStream import InputStream
; from javax.xml.transform.URIResolver import URIResolver
; from org.allbinary.data.tree.dom.BasicUriResolver import BasicUriResolver
; from org.allbinary.data.tree.dom.StoreUriResolver import StoreUriResolver
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory import ServiceClientInformationInterfaceFactory
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from views.compound.objectConfig.CompoundContextTransformInfoObjectConfig import CompoundContextTransformInfoObjectConfig
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

