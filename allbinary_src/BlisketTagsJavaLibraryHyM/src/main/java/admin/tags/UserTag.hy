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
(defclass [java_inherited_overloads] UserTag [TableTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "role" None))
    (. (vars self) (setdefault "enable" None))
    None)
  (defn _init_fields [self]
    (when (not-in "role" (vars self))
      (setv self.role None))
    (when (not-in "enable" (vars self))
      (setv self.enable None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import admin.taghelpers.UserHelperFactory [UserHelperFactory])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.setTagHelperFactory (UserHelperFactory))
    (self.setTagRequestHelperFactory (UserHelperFactory))
    None)
  (defn setRole [self #^ str value]
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (setv self.role value)
    (. (self.getPropertiesHashMap) (put UserRoleData.NAME self.role))
    None)
  (defn setEnable [self #^ str value]
    (import org.allbinary.business.entry.EntryData [EntryData])
    (setv self.enable value)
    (. (self.getPropertiesHashMap) (put (. (EntryData.getInstance) ENABLE) self.enable))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (try
      (when (java_predicate self "isEnabled")
        (return (java_super_call (super) "doStartTag")))
      (return self.SKIP_BODY)
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from javax.servlet.jsp.JspTagException import JspTagException
; from admin.taghelpers.UserHelperFactory import UserHelperFactory
; from org.allbinary.business.entry.EntryData import EntryData
; from org.allbinary.business.user.role.UserRoleData import UserRoleData
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler

