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
; package views.business.context.modules.storefront.customizer.template.objectConfig
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfig [TransformInfoObjectConfig])
(defclass [java_inherited_overloads] NoTemplateTransformInfoObjectConfig [TransformInfoObjectConfig]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args))
    None)
  (defn _constructor1 [self transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    None)
  (defn _constructor2 [self transformInfoInterface document]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Document [Document])
    (. (super) (__init__ transformInfoInterface document))
    (__class__._init_fields self)
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn _constructor3 [self transformInfoInterface name type_]
    (__class__._java_defaults self)
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface name type_))
    (__class__._init_fields self)
    (self.setDocument (self.generate (self.toXmlDoc)))
    None)
  (defn generate [self objectConfigDocument]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.logic.visual.transform.info.TransformInfoData [TransformInfoData])
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData [TransformInfoObjectConfigData])
    (import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil [TransformTemplateCustomizerUtil])
    (import org.w3c.dom.Document [Document])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv docString (XmlDocumentHelper.toString objectConfigDocument))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Initial ObjectConfig: " docString) self "generate()"))
    (setv storeName (. (self.getTransformInfoInterface) (getStoreName)))
    (setv viewName (. (self.getTransformInfoInterface) (getName)))
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv VARKEY (. (TransformInfoObjectConfigData.getInstance) VARKEY))
    (hashMap.put (+ VARKEY (str (. (StoreFrontData.getInstance) NAME))) storeName)
    (hashMap.put (+ VARKEY (str (. (TransformInfoData.getInstance) OWNER))) viewName)
    (setv pageName (. (TransformTemplateCustomizerUtil.getInstance) (getPageNameHack (. (self.getTransformInfoInterface) (getName)) (. (self.getTransformInfoInterface) (getStoreName)))))
    (hashMap.put (+ VARKEY (str (. (TransformInfoData.getInstance) PARTIAL))) pageName)
    (setv replace (Replace hashMap))
    (setv newObjectConfigDocument (DomDocumentHelper.create (replace.all docString)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
      (self.logUtil.putF (+ "Final ObjectConfig: " (XmlDocumentHelper.toString newObjectConfigDocument)) self "generate()"))
    (return newObjectConfigDocument)))

; from java.util.HashMap import HashMap
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.logic.visual.transform.info.TransformInfoData import TransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigData import TransformInfoObjectConfigData
; from org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil import TransformTemplateCustomizerUtil
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

