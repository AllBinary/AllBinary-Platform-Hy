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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.CustomTagSupport [CustomTagSupport])
(defclass [java_inherited_overloads] MultipartRequestParamForwardTag [CustomTagSupport]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "page" None))
    (. (vars self) (setdefault "command" None))
    (. (vars self) (setdefault "paramVector" None))
    None)
  (defn _init_fields [self]
    (when (not-in "page" (vars self))
      (setv self.page None))
    (when (not-in "command" (vars self))
      (setv self.command None))
    (when (not-in "paramVector" (vars self))
      (setv self.paramVector None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn setPage [self #^ str page]
    (setv self.page page)
    None)
  (defn setCommand [self #^ str command]
    (setv self.command command)
    None)
  (defn setParamVector [self #^ BasicArrayList paramVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.paramVector paramVector)
    None)
  (defn doStartTag [self]
    (import admin.tags.ParentInventoryTagHelper [ParentInventoryTagHelper])
    (import admin.tags.AbTagData [AbTagData])
    (import java.util.HashMap [HashMap])
    (import admin.taghelpers.MultipartRequestParamForwardHelper [MultipartRequestParamForwardHelper])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import tags.HelperTag [HelperTag])
    (try
      (setv parentTag (self.getParent))
      (. (ParentInventoryTagHelper.getInstance) (isValid self parentTag))
      (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
      (hashMap.put AbTagData.PARENT parentTag)
      (setv multipartRequestParamForwardHelper (MultipartRequestParamForwardHelper parentTag self.page self.command self.paramVector self.pageContext))
      (multipartRequestParamForwardHelper.forward)
      (return Tag.SKIP_BODY)
      (except [e LicensingException]
        (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
        (return Tag.SKIP_BODY))
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return Tag.SKIP_BODY)))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.servlet.jsp.JspTagException import JspTagException
; from javax.servlet.jsp.tagext.Tag import Tag
; from admin.taghelpers.MultipartRequestParamForwardHelper import MultipartRequestParamForwardHelper
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from tags.HelperTag import HelperTag

