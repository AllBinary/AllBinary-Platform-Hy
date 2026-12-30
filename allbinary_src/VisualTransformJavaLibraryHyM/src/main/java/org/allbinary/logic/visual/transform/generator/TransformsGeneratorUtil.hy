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
; package org.allbinary.logic.visual.transform.generator
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TransformsGeneratorUtil []
  (setv #^ TransformsGeneratorUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return TransformsGeneratorUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn generateComponentsFromObjectConfig_j3 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ str group]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Started Group: " (if (is-not group None) group "null")) self "generateComponentsFromObjectConfig(2)"))
    (setv transformInfoObjectConfigInterface (transformInfoInterface.getObjectConfigInterface))
    (setv result (self.generateComponentsFromObjectConfig abeClientInformation transformInfoObjectConfigInterface transformInfoInterface group))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "End Group: " (if (is-not group None) group "null")) self "generateComponentsFromObjectConfig(2)"))
    (return result))
  (defn generateComponentsFromObjectConfig_j4 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoObjectConfigInterface transformInfoObjectConfigInterface #^ TransformInfoInterface transformInfoInterface #^ str group]
    (import org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil [TransformGeneratorUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoDomNode [TransformInfoDomNode])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Started Group: " (if (is-not group None) group "null")) self "generateComponentsFromObjectConfig()"))
    (setv transformInfoObjectConfigComponentVector (transformInfoObjectConfigInterface.getTransformsGroup group))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Processing ")
      (stringBuffer.appendint (transformInfoObjectConfigComponentVector.size))
      (stringBuffer.append " Components Group: ")
      (stringBuffer.append group)
      (self.logUtil.putF (str stringBuffer) self "generateComponentsFromObjectConfig()"))
    (when (< (transformInfoObjectConfigComponentVector.size) 1)
      (raise (Exception "No Pages Generated For Template.")))
    (setv size (transformInfoObjectConfigComponentVector.size))
    (for [index (range 0 size)]
      (setv transformInfoObjectConfigComponent (transformInfoObjectConfigComponentVector.get index))
      (. (TransformGeneratorUtil.getInstance) (generate abeClientInformation transformInfoObjectConfigComponent transformInfoInterface)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Done Group: " (if (is-not group None) group "null")) self "generateComponentsFromObjectConfig()"))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "<!-- Generated all template views successfully for View: ")
    (stringBuffer.append (transformInfoInterface.getName))
    (stringBuffer.append "-->")
    (return (str stringBuffer)))
  (defn generateComponentsFromObjectConfig [self #* args]
    (setv implementation (__class__.__dict__.get (+ "generateComponentsFromObjectConfig_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (generateComponentsFromObjectConfig #* args)))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoDomNode import TransformInfoDomNode
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface import TransformInfoObjectConfigInterface
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TransformsGeneratorUtil_instance []
  (return (TransformsGeneratorUtil)))

(lazy_static TransformsGeneratorUtil "instance" _TransformsGeneratorUtil_instance)

