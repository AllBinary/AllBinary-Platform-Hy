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
; package tags.admin
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.StoreValidationTransformTag [StoreValidationTransformTag])
(defclass [java_inherited_overloads] UserTag [StoreValidationTransformTag]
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
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (setv self.role value)
    (. (self.getPropertiesHashMap) (put UserRoleData.NAME self.role))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.communication.sql.SqlStrings [SqlStrings])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (try
      (when (is-not (self.getCommand) None)
        (cond
          (= (java_compare_to (self.getCommand) GLOBALS2.NEW) 0)
            (do
              (self.setName "New User View")
              (self.setObjectFile "views.admin.user.NewUserView"))
          (or (= (java_compare_to (self.getCommand) self.commonStrings.INSERT) 0) (= (java_compare_to (self.getCommand) (. (SqlStrings.getInstance) INSERT_INTO)) 0))
            (do
              (self.setName "Add Validation User View")
              (self.setObjectFile "views.admin.user.AddValidationUserView"))
          (= (java_compare_to (self.getCommand) GLOBALS2.VIEW) 0)
            (do
              (self.setName "Validation User View")
              (self.setObjectFile "views.admin.user.ViewValidationUserView"))
          (= (java_compare_to (self.getCommand) GLOBALS2.EDIT) 0)
            (do
              (self.setName "Validation User View")
              (self.setObjectFile "views.admin.user.EditValidationUserView"))
          (or (= (java_compare_to (self.getCommand) self.commonStrings.UPDATE) 0) (= (java_compare_to (self.getCommand) (. (SqlStrings.getInstance) UPDATE)) 0))
            (do
              (self.setName "Update Validation User View")
              (self.setObjectFile "views.admin.user.UpdateValidationUserView"))
          (= (java_compare_to (self.getCommand) self.commonStrings.DELETE) 0)
            (do
              (self.setName "Delete Validation User View")
              (self.setObjectFile "views.admin.user.DeleteValidationUserView"))
          (= (java_compare_to (self.getCommand) GLOBALS2.BACKUP) 0)
            (raise (Exception "View not implemented"))
          (= (java_compare_to (self.getCommand) GLOBALS2.RESTORE) 0)
            (raise (Exception "View not implemented"))
          (= (java_compare_to (self.getCommand) self.commonStrings.DROP) 0)
            (raise (Exception "View not implemented"))
          (= (java_compare_to (self.getCommand) self.commonStrings.CREATE) 0)
            (raise (Exception "View not implemented"))
          True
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
; from org.allbinary.logic.communication.sql.SqlStrings import SqlStrings
; from org.allbinary.globals.GLOBALS2 import GLOBALS2

