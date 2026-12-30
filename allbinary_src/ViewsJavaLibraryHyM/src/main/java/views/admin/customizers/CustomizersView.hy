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
; package views.admin.customizers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import views.business.context.modules.storefront.HttpStoreComponentView [HttpStoreComponentView])
(defclass [java_inherited_overloads] CustomizersView [#* (java_bases HttpStoreComponentView DomNodeInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "customizersVector" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "customizersVector" (vars self))
      (setv self.customizersVector None))
    None)
  (defn __init__ [self #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder [TransformInfoEntityBuilder])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.customizersVector (. (TransformInfoEntityBuilder.getInstance) (getNames (. (self.getWeblisketSession) (getStoreName)))))
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (import org.allbinary.logic.control.sort.StringComparator [StringComparator])
    (import org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData [CustomizerTransformInfoData])
    (import org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizerData [TransformTemplateCustomizerData])
    (import org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizersData [TransformTemplateCustomizersData])
    (import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData [BodyData])
    (import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData [TitleData])
    (import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil [TransformTemplateCustomizerUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (setv node (document.createElement TransformTemplateCustomizersData.NAME))
      (setv unsortedCustomizerViewVector (BasicArrayListD))
      (setv size (self.customizersVector.size))
      (for [index (range 0 size)]
        (setv viewName (self.customizersVector.get index))
        (when (and (> (viewName.find CustomizerTransformInfoData.NAME) 0) (> (viewName.find GLOBALS2.EDIT) 0) (> (viewName.find (. (BodyData.getInstance) VIEWNAMEKEY)) 0) (> (viewName.find (. (TitleData.getInstance) VIEWNAMEKEY)) 0))
          (unsortedCustomizerViewVector.add viewName)))
      (setv objectArray (unsortedCustomizerViewVector.toArray))
      (Arrays.sort objectArray (StringComparator))
      (for [index (range 0 (len objectArray))]
        (setv viewName (get objectArray index))
        (setv viewNameNode ((getattr ModDomHelper "createNameValueNodes_j4_1" ModDomHelper.createNameValueNodes) document TransformTemplateCustomizerData.NAME viewName (. (TransformTemplateCustomizerUtil.getInstance) (getPageNameHack viewName (. (self.getWeblisketSession) (getStoreName))))))
        (node.appendChild viewNameNode))
      (return node)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) XSLLOGGINGERROR))
          (self.logUtil.put self.commonStrings.FAILURE self "toXmlNode" e))
        (return None)))
    None)
  (defn addDomNodeInterfaces [self]
    (self.addDomNodeInterface self)
    None)
  (defn view [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (try
      (self.addDomNodeInterfaces)
      (return (java_super_call (super) "view"))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERERROR))
          (self.logUtil.put self.commonStrings.EXCEPTION self "view()" e))
        (raise e)))
    None))

; from java.util.Arrays import Arrays
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder import TransformInfoEntityBuilder
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.globals.GLOBALS2 import GLOBALS2
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.sort.StringComparator import StringComparator
; from org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData import CustomizerTransformInfoData
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizerData import TransformTemplateCustomizerData
; from org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizersData import TransformTemplateCustomizersData
; from org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData import BodyData
; from org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData import TitleData
; from org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil import TransformTemplateCustomizerUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.util.Arrays [Arrays])

