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
; package org.allbinary.logic.visual.transform.info.objectConfig.generator
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactoryInterface [TransformInfoObjectConfigGeneratorFactoryInterface])
(defclass TransformInfoObjectConfigGeneratorFactory [TransformInfoObjectConfigGeneratorFactoryInterface]
  (setv #^ TransformInfoObjectConfigGeneratorFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return TransformInfoObjectConfigGeneratorFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j1 [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.visual.transform.info.objectConfig.generator.StoreFileGenerator [StoreFileGenerator])
    (import org.allbinary.logic.visual.transform.info.objectConfig.generator.BasicGenerator [BasicGenerator])
    (import org.allbinary.logic.io.InputOutputTypeData [InputOutputTypeData])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv type_ (. (transformInfoInterface.getObjectConfigInterface) (getOutputTypeName)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF (+ "Generating Instance for type: " (if (is-not type_ None) type_ "null")) self commonStrings.GET_INSTANCE))
    (cond
      (or (is type_ None) (= (java_compare_to type_ (. (InputOutputTypeData.getInstance) RESPONSE)) 0) (java_predicate transformInfoInterface "isChild"))
        (return (BasicGenerator))
      (= (java_compare_to type_ (. (InputOutputTypeData.getInstance) FILE)) 0)
        (return (StoreFileGenerator transformInfoInterface))
      True
        (raise (Exception "No Such TransformInfoObjectConfigGenerator Type")))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.InputOutputTypeData import InputOutputTypeData
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _TransformInfoObjectConfigGeneratorFactory_instance []
  (return (TransformInfoObjectConfigGeneratorFactory)))

(lazy_static TransformInfoObjectConfigGeneratorFactory "instance" _TransformInfoObjectConfigGeneratorFactory_instance)

