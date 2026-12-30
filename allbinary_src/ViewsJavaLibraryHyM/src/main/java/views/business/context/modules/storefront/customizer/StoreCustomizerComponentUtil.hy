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
; package views.business.context.modules.storefront.customizer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StoreCustomizerComponentUtil []
  (setv #^ StoreCustomizerComponentUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return StoreCustomizerComponentUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn generate_j2 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface]
    (import views.business.context.modules.storefront.customizer.CustomizerUtil [CustomizerUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Generating Modified Views For: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self "generateModifiedViews()"))
    (setv customizerUtil (CustomizerUtil.getInstance))
    (setv allCustomizedViews (customizerUtil.getTransformInfoObjectConfigGroupComponentNodes transformInfoInterface))
    (setv size (allCustomizedViews.size))
    (for [index (range 0 size)]
      (setv nextTransformInfoInterface (allCustomizedViews.get index))
      (setv allViewsToBeModified (customizerUtil.getTransformInfoObjectConfigComponentNodesToCustomize transformInfoInterface nextTransformInfoInterface))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "View or component that was modified by a Customizer: " (if (is-not (setx _js (nextTransformInfoInterface.getName)) None) _js "null")) self "generateModifiedViews()"))
      (self.generate abeClientInformation transformInfoInterface allViewsToBeModified))
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn generate_j3 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ BasicArrayList allViewsToBeModifiedVector]
    (import views.business.context.modules.storefront.customizer.CustomizerUtil [CustomizerUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil [TransformGeneratorUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv customizerUtil (CustomizerUtil.getInstance))
    (setv size (allViewsToBeModifiedVector.size))
    (for [index (range 0 size)]
      (setv nextTransformInfoInterface (allViewsToBeModifiedVector.get index))
      (setv specifiedTransformInfoInterface (customizerUtil.getTransformInfoInterfaceToCustomize transformInfoInterface nextTransformInfoInterface))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Retrieved: " (if (is-not (setx _js (specifiedTransformInfoInterface.getName)) None) _js "null")) self "generateModifiedViews()"))
      (. (TransformGeneratorUtil.getInstance) (generate abeClientInformation nextTransformInfoInterface specifiedTransformInfoInterface)))
    None)
  (defn generate [self #* args]
    (setv implementation (__class__.__dict__.get (+ "generate_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (generate #* args)))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil import TransformGeneratorUtil
; from org.allbinary.logic.visual.transform.info.TransformInfo import TransformInfo
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _StoreCustomizerComponentUtil_instance []
  (return (StoreCustomizerComponentUtil)))

(lazy_static StoreCustomizerComponentUtil "instance" _StoreCustomizerComponentUtil_instance)

