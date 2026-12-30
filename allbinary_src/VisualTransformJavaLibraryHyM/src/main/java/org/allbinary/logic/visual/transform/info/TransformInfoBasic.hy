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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.business.context.AbContext [AbContext])
(import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
;Hack class should not exist
(defclass [java_inherited_overloads] TransformInfoBasic [#* (java_bases AbContext TransformInfoHttpInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "storeFrontInterface" None))
    None)
  (defn _init_fields [self]
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    None)
  (defn __init__ [self #^ StoreFrontInterface storeFrontInterface #^ HashMap propertiesHashMap #^ PageContext pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (. (super) (__init__ propertiesHashMap pageContext))
    (__class__._init_fields self)
    (setv self.storeFrontInterface storeFrontInterface)
    None)
  (defn getStoreName [self]
    (return (self.storeFrontInterface.getName)))
  (defn log [self]
    (return self.commonStrings.NOT_IMPLEMENTED))
  (defn override [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    None)
  (defn getName [self]
    (return None))
  (defn getObjectFile [self]
    (return None))
  (defn getObject [self]
    (return None))
  (defn getObjectConfigInterface [self]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    (return None))
  (defn setObjectConfigInterface [self #^ TransformInfoObjectConfigInterface transformInfoObjectConfigInterface]
    (import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface [TransformInfoObjectConfigInterface])
    None)
  (defn getTemplateFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return None))
  (defn getTemplateFile [self]
    (return None))
  (defn getTemplate [self]
    (return None))
  (defn getDataFilePath [self]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (return None))
  (defn getDataFile [self]
    (return None))
  (defn getDataDocument [self]
    (import org.w3c.dom.Document [Document])
    (raise (Exception self.commonStrings.NOT_IMPLEMENTED)))
  (defn setName [self #^ str value]
    None)
  (defn setStoreName [self #^ str value]
    None)
  (defn setObjectFile [self #^ str value]
    None)
  (defn setObject [self #^ object anyType]
    None)
  (defn setObjectConfigFile [self #^ str value]
    None)
  (defn setTemplateFile [self #^ str value]
    None)
  (defn setTemplate [self #^ str value]
    None)
  (defn setDataFile [self #^ str value]
    None)
  (defn setData [self #^ str value]
    None)
  (defn setChild [self]
    None)
  (defn isChild [self]
    (return True))
  (defn getImportUriPath [self]
    (return None))
  (defn setImportUriPath [self #^ str importUriPath]
    None)
  (defn getKey [self]
    (return None))
  (defn toVector [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return None))
  (defn toHashMap [self]
    (import java.util.HashMap [HashMap])
    (return None))
  (defn getWeblisketSession [self]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (return (java_super_call (super) "getWeblisketSession")))
  (defn getPageContext [self]
    (return (java_super_call (super) "getPageContext")))
  (defn getPropertiesHashMap [self]
    (import java.util.HashMap [HashMap])
    (return (java_super_call (super) "getPropertiesHashMap"))))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface import TransformInfoObjectConfigInterface
; from org.w3c.dom.Document import Document
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface import WeblisketSessionInterface

