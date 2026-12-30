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
; package admin.tags
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import admin.tags.TableTag [TableTag])
(defclass [java_inherited_overloads] InventoryTag [TableTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "storeName" None))
    None)
  (defn _init_fields [self]
    (when (not-in "storeName" (vars self))
      (setv self.storeName None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import admin.taghelpers.InventoryHelperFactory [InventoryHelperFactory])
    (import admin.taghelpers.InventoryRequestHelperFactory [InventoryRequestHelperFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setTagHelperFactory (InventoryHelperFactory))
    (self.setTagRequestHelperFactory (InventoryRequestHelperFactory))
    None)
  (defn setStoreName [self #^ str value]
    (setv self.storeName value)
    None)
  (defn doStartTag [self]
    (import admin.tags.ParentInventoryTagHelper [ParentInventoryTagHelper])
    (import admin.tags.AbTagData [AbTagData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (try
      (when (java_predicate self "isEnabled")
        (when (is-not (self.getCommand) None)
          (when (and (!= (java_compare_to (self.getCommand) GLOBALS2.BACKUP) 0) (!= (java_compare_to (self.getCommand) GLOBALS2.RESTORE) 0) (!= (java_compare_to (self.getCommand) self.commonStrings.CREATE) 0) (!= (java_compare_to (self.getCommand) self.commonStrings.DROP) 0))
            (setv parentTag (self.getParent))
            (. (ParentInventoryTagHelper.getInstance) (isValid self parentTag))
            (. (self.getPropertiesHashMap) (put AbTagData.PARENT parentTag))
            (. (self.getPropertiesHashMap) (put (. (StoreFrontData.getInstance) NAME) self.storeName)))
          (return (java_super_call (super) "doStartTag"))))
      (return self.SKIP_BODY)
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from javax.servlet.jsp.JspTagException import JspTagException
; from javax.servlet.jsp.tagext.Tag import Tag
; from admin.taghelpers.InventoryHelperFactory import InventoryHelperFactory
; from admin.taghelpers.InventoryRequestHelperFactory import InventoryRequestHelperFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.globals.GLOBALS2 import GLOBALS2

