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
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.business.user.modules.User [User])
(defclass [java_inherited_overloads] WorkflowEditorWebStoreAdminUser [User]
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (. (super) (__init__))
    None)
  (defn _constructor1 [self #^ HashMap userHashMap]
    (import java.util.HashMap [HashMap])
    (. (super) (__init__ userHashMap))
    None)
  (defn validateSession [self #^ WeblisketSessionInterface weblisketSession]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (java_super_call (super) "validateSession" weblisketSession)
    (self.updateSession weblisketSession)
    None)
  (defn updateSession [self #^ WeblisketSessionInterface weblisketSession]
    (import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface [WeblisketSessionInterface])
    (weblisketSession.setStoreName (self.getPermissions))
    None))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface import WeblisketSessionInterface

