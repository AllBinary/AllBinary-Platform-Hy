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
; package org.allbinary.business.user.modules.admin.store.web.workflow.editor
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.user.UserFactoryInterface [UserFactoryInterface])
(defclass WorkflowEditorWebStoreAdminUserFactory [UserFactoryInterface]
  (defn __init__ [self]
    None)
  (defn getInstance_j0 [self]
    (import org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUser [WorkflowEditorWebStoreAdminUser])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (return (WorkflowEditorWebStoreAdminUser)))
  (defn getInstance_j1 [self #^ HashMap hashMap]
    (import org.allbinary.business.user.modules.admin.store.web.workflow.editor.WorkflowEditorWebStoreAdminUser [WorkflowEditorWebStoreAdminUser])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.UserInterface [UserInterface])
    (return (WorkflowEditorWebStoreAdminUser hashMap)))
  (defn getInstance [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from org.allbinary.business.user.UserInterface import UserInterface

