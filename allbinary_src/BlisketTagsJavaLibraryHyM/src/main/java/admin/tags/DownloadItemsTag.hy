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
(import admin.tags.TableTag [TableTag])
(defclass [java_inherited_overloads] DownloadItemsTag [TableTag]
  (defn __init__ [self]
    (import admin.taghelpers.DownloadItemsHelperFactory [DownloadItemsHelperFactory])
    (import admin.taghelpers.DownloadItemsRequestHelperFactory [DownloadItemsRequestHelperFactory])
    (. (super) (__init__))
    (self.setTagHelperFactory (DownloadItemsHelperFactory))
    (self.setTagRequestHelperFactory (DownloadItemsRequestHelperFactory))
    None)
  (defn doStartTag [self]
    (import admin.tags.ParentInventoryTagHelper [ParentInventoryTagHelper])
    (import admin.tags.AbTagData [AbTagData])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (try
      (when (java_predicate self "isEnabled")
        (when (is-not (self.getCommand) None)
          (when (and (!= (. (self.getCommand) (compareTo GLOBALS2.BACKUP)) 0) (!= (. (self.getCommand) (compareTo GLOBALS2.RESTORE)) 0) (!= (. (self.getCommand) (compareTo self.commonStrings.CREATE)) 0) (!= (. (self.getCommand) (compareTo self.commonStrings.DROP)) 0))
            (setv parentTag (self.getParent))
            (. (ParentInventoryTagHelper.getInstance) (isValid self parentTag))
            (. (self.getPropertiesHashMap) (put AbTagData.PARENT parentTag)))
          (return (java_super_call (super) "doStartTag"))))
      (return self.SKIP_BODY)
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from javax.servlet.jsp.JspTagException import JspTagException
; from javax.servlet.jsp.tagext.Tag import Tag
; from admin.taghelpers.DownloadItemsHelperFactory import DownloadItemsHelperFactory
; from admin.taghelpers.DownloadItemsRequestHelperFactory import DownloadItemsRequestHelperFactory
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.globals.GLOBALS2 import GLOBALS2

