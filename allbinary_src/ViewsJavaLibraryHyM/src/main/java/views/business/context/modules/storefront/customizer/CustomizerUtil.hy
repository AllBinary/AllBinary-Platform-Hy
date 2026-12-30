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
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass CustomizerUtil []
  (setv #^ CustomizerUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn [staticmethod] getInstance []
    (return CustomizerUtil.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getTransformInfoInterfaceToCustomize [self #^ TransformInfoInterface customizerTransformInfoInterface #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.data.tables.transform.info.TransformInfoEntity [TransformInfoEntity])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (customizerTransformInfoInterface.getName)) None) _js "null")) self "getTransformInfoInterfaceToCustomize()"))
    (setv transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
    (setv viewName (transformInfoInterface.getName))
    (setv httpTransformInfoInterface customizerTransformInfoInterface)
    (setv customizedTransformInfoInterface (transformInfoEntityInterface.get viewName (httpTransformInfoInterface.getPropertiesHashMap) (httpTransformInfoInterface.getPageContext)))
    (return customizedTransformInfoInterface))
  (defn getTransformInfoObjectConfigComponentNodesToCustomize [self #^ TransformInfoInterface customizerTransformInfoInterface #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntity [TransformInfoEntity])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (customizerTransformInfoInterface.getName)) None) _js "null")) self "getTransformInfoObjectConfigComponentNodesToCustomize()"))
    (setv transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
    (setv viewName (transformInfoInterface.getName))
    (setv httpTransformInfoInterface customizerTransformInfoInterface)
    (setv customizedTransformInfoInterface (transformInfoEntityInterface.get viewName (httpTransformInfoInterface.getPropertiesHashMap) (httpTransformInfoInterface.getPageContext)))
    (return (self.getTransformInfoObjectConfigComponentNodes customizedTransformInfoInterface)))
  (defn getTransformInfoObjectConfigComponentNodes [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self "getTransformInfoObjectConfigComponentNodes()"))
    (setv transformInfoObjectConfigInterface (transformInfoInterface.getObjectConfigInterface))
    (return (transformInfoObjectConfigInterface.getTransforms)))
  (defn getTransformInfoObjectConfigGroupComponentNodes [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self "getTransformInfoObjectConfigComponentNodes()"))
    (setv transformInfoObjectConfigInterface (transformInfoInterface.getObjectConfigInterface))
    (return (transformInfoObjectConfigInterface.getGroupTransforms)))
  (defn insert [self #^ TransformInfoInterface transformInfoInterface #^ DomNodeInterface domNodeInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntity [TransformInfoEntity])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self "insert()"))
    (setv transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
    (setv allViewsToBeModified (self.getTransformInfoObjectConfigGroupComponentNodes transformInfoInterface))
    (setv document (DomDocumentHelper.create))
    (document.appendChild (domNodeInterface.toXmlNode document))
    (setv documentString (XmlDocumentHelper.toString document))
    (setv stringBuffer (StringMaker))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (stringBuffer.append "Total Views For Modification: ")
      (stringBuffer.appendint (allViewsToBeModified.size))
      (stringBuffer.append " New Xml/Data: ")
      (stringBuffer.append documentString)
      (self.logUtil.putF (str stringBuffer) self "insert()"))
    (transformInfoInterface.setData documentString)
    (setv size (allViewsToBeModified.size))
    (for [index (range 0 size)]
      (setv transformInfo (allViewsToBeModified.get index))
      (setv viewNameOfViewToBeModified (transformInfo.getName))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append (transformInfoInterface.getName))
        (stringBuffer.append " is modifying view: ")
        (stringBuffer.append viewNameOfViewToBeModified)
        (self.logUtil.putF (str stringBuffer) self "insert()"))
      (setv httpTransformInfoInterface transformInfoInterface)
      (setv specifiedTransformInfoInterface (transformInfoEntityInterface.get viewNameOfViewToBeModified (httpTransformInfoInterface.getPropertiesHashMap) (httpTransformInfoInterface.getPageContext)))
      (if (is specifiedTransformInfoInterface None)
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (stringBuffer.delete 0 (stringBuffer.length))
          (stringBuffer.append (transformInfoInterface.getName))
          (stringBuffer.append " is unable to add data to view: ")
          (stringBuffer.append viewNameOfViewToBeModified)
          (stringBuffer.append " since it does not exist")
          (self.logUtil.putF (str stringBuffer) self "insert()"))
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (self.logUtil.putF (+ (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null") " is adding data to view: " (if (is-not viewNameOfViewToBeModified None) viewNameOfViewToBeModified "null")) self "insert()"))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
            (stringBuffer.delete 0 (stringBuffer.length))
            (stringBuffer.append viewNameOfViewToBeModified)
            (stringBuffer.append " is changing data in ")
            (stringBuffer.append (str (specifiedTransformInfoInterface.getDataFilePath)))
            (stringBuffer.append " to the following data:\n")
            (stringBuffer.append documentString)
            (self.logUtil.putF (str stringBuffer) self "insert()"))
          (self.write specifiedTransformInfoInterface documentString))))
    None)
  (defn write [self #^ TransformInfoInterface specifiedTransformInfoInterface #^ str documentString]
    (import org.allbinary.data.tables.transform.info.TransformInfoEntity [TransformInfoEntity])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (specifiedTransformInfoInterface.getName)) None) _js "null")) self "write()"))
    (setv transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
    (specifiedTransformInfoInterface.setData documentString)
    (transformInfoEntityInterface.update (specifiedTransformInfoInterface.toHashMap))
    None)
  (defn getViewDataForComponentsInObjectConfig [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntity [TransformInfoEntity])
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.visual.transform.info.TransformInfo [TransformInfo])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "View Name: " (if (is-not (setx _js (transformInfoInterface.getName)) None) _js "null")) self "getViewDataForComponentsInObjectConfig()"))
    (setv transformInfoObjectConfigInterface (transformInfoInterface.getObjectConfigInterface))
    (setv allViewsToBeModified (transformInfoObjectConfigInterface.getGroupTransforms))
    (setv transformInfoEntityInterface (TransformInfoEntityBuilder.getInstance))
    (setv size (allViewsToBeModified.size))
    (for [index (range 0 size)]
      (setv nextTransformInfoInterface (allViewsToBeModified.get index))
      (setv viewNameOfViewToBeModified (nextTransformInfoInterface.getName))
      (setv httpTransformInfoInterface transformInfoInterface)
      (setv specifiedTransformInfoInterface (transformInfoEntityInterface.get viewNameOfViewToBeModified (httpTransformInfoInterface.getPropertiesHashMap) (httpTransformInfoInterface.getPageContext)))
      (return (specifiedTransformInfoInterface.getDataDocument)))
    (raise (Exception "No Components Specified in ObjectConfig"))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.data.tables.transform.info.TransformInfoEntity import TransformInfoEntity
; from org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder import TransformInfoEntityBuilder
; from org.allbinary.data.tree.dom.DomNodeInterface import DomNodeInterface
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.info.TransformInfo import TransformInfo
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface import TransformInfoObjectConfigInterface
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _CustomizerUtil_instance []
  (return (CustomizerUtil)))

(lazy_static CustomizerUtil "instance" _CustomizerUtil_instance)

