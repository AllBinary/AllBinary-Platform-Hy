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
; package tags.generic.user
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.StoreValidationTransformTag [StoreValidationTransformTag])
(defclass [java_inherited_overloads] UsersTag [StoreValidationTransformTag]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "role" None))
    None)
  (defn _init_fields [self]
    (when (not-in "role" (vars self))
      (setv self.role None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    None)
  (defn setRole [self #^ str value]
    (setv self.role value)
    None)
  (defn doStartTag [self]
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (try
      (self.setName "Generic Users View")
      (self.setObjectFile "views.generic.user.UsersValidationView")
      (when (is-not (self.getCommand) None)
        (. (self.getPropertiesHashMap) (put UserRoleData.NAME self.role))
        (if (= (java_compare_to (self.getCommand) GLOBALS2.VIEW) 0)
          None
          (raise (Exception (+ "No Such View Command: " (if (is-not (setx _js (self.getCommand)) None) _js "null")))))
        (return (java_super_call (super) "doStartTag")))
      (raise (Exception "Command Null"))
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from javax.servlet.jsp.JspTagException import JspTagException
; from org.allbinary.business.user.role.UserRoleData import UserRoleData
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.globals.GLOBALS2 import GLOBALS2

