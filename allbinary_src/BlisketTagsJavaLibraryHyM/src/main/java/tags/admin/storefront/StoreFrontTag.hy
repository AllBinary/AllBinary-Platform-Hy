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
; package tags.admin.storefront
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import tags.StoreValidationTransformTag [StoreValidationTransformTag])
(defclass [java_inherited_overloads] StoreFrontTag [StoreValidationTransformTag]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn doStartTag [self]
    (import org.allbinary.logic.communication.http.request.AbResponseHandler [AbResponseHandler])
    (import org.allbinary.logic.system.security.licensing.LicensingException [LicensingException])
    (import org.allbinary.globals.GLOBALS2 [GLOBALS2])
    (try
      (when (is-not (self.getCommand) None)
        (cond
          (= (java_compare_to (self.getCommand) self.commonStrings.INSERT) 0)
            (do
              (self.setName "Add Validation StoreFront View")
              (self.setObjectFile "views.admin.storefront.AddValidationStoreFrontView"))
          (= (java_compare_to (self.getCommand) GLOBALS2.VIEW) 0)
            (raise (Exception "View not implemented"))
          (= (java_compare_to (self.getCommand) GLOBALS2.EDIT) 0)
            (do
              (self.setName "Edit Validation StoreFront View")
              (self.setObjectFile "views.admin.storefront.EditValidationStoreFrontView"))
          (= (java_compare_to (self.getCommand) self.commonStrings.UPDATE) 0)
            (do
              (self.setName "Update Validation StoreFront View")
              (self.setObjectFile "views.admin.storefront.UpdateValidationStoreFrontView"))
          (= (java_compare_to (self.getCommand) self.commonStrings.DELETE) 0)
            (do
              (self.setName "Delete Validation StoreFront View")
              (self.setObjectFile "views.admin.storefront.DeleteValidationStoreFrontView"))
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
      (except [e LicensingException]
        (AbResponseHandler.sendJspTagLicensingRedirect self.pageContext e)
        (return self.SKIP_BODY))
      (except [e Exception]
        (AbResponseHandler.sendJspTagRedirect self.pageContext e)
        (return self.SKIP_BODY)))
    None))

; from javax.servlet.jsp.JspTagException import JspTagException
; from org.allbinary.logic.communication.http.request.AbResponseHandler import AbResponseHandler
; from org.allbinary.logic.system.security.licensing.LicensingException import LicensingException
; from org.allbinary.globals.GLOBALS2 import GLOBALS2

