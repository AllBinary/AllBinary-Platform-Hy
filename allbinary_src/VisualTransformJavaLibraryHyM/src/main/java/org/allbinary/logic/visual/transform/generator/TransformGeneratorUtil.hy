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
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass TransformGeneratorUtil []
  (setv #^ TransformGeneratorUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return TransformGeneratorUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn generate_j3_1 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface #^ TransformInfoInterface ownerTransformInfoInterface]
    (import org.allbinary.logic.io.InputOutputTypeData [InputOutputTypeData])
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.TransformFactory [TransformFactory])
    (import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator [StoreFileGenerator])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (self.logUtil.putF (+ "Generating View: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self "generate()"))
      (setv componentInterface (. (TransformFactory.getInstance) (getInstance abeClientInformation (transformInfoInterface.getName) ownerTransformInfoInterface)))
      (setv result (componentInterface.view))
      (setv httpTransformInfoInterface (componentInterface.getTransformInfoInterface))
      (setv inputOutputTypeData (InputOutputTypeData.getInstance))
      (if (>= (result.find "<HTML>") 0)
        (. (httpTransformInfoInterface.getPropertiesHashMap) (put inputOutputTypeData.NAME inputOutputTypeData.DEFAULT))
        (. (httpTransformInfoInterface.getPropertiesHashMap) (put inputOutputTypeData.NAME inputOutputTypeData.DEFAULT_FRAGMENT)))
      (. (StoreFileGenerator (componentInterface.getTransformInfoInterface)) (process result))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) SQLTAGSERROR))
          (self.logUtil.put "Failed to generate a view" self "generate()" e))
        (raise e)))
    None)
  (defn generate_j3_2 [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoDomNode transformInfoDomNode #^ TransformInfoInterface ownerTransformInfoInterface]
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoDomNode [TransformInfoDomNode])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    ((if (= (. (type self) __name__) "TransformGeneratorUtil") (getattr self "generate_j3_1" self.generate) self.generate) abeClientInformation (transformInfoDomNode.getTransformInfoInterface) ownerTransformInfoInterface)
    None)
  (defn generate [self #* args]
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "AbeClientInformationInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "TransformInfoInterface")))))
      (return ((. (get __class__.__dict__ "generate_j3_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "generate_j3_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "generate_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (generate #* args)))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.InputOutputTypeData import InputOutputTypeData
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.TransformFactory import TransformFactory
; from org.allbinary.logic.visual.transform.TransformInterface import TransformInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoDomNode import TransformInfoDomNode
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator import StoreFileGenerator
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TransformGeneratorUtil_instance []
  (return (TransformGeneratorUtil)))

(lazy_static TransformGeneratorUtil "instance" _TransformGeneratorUtil_instance)

