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
; package org.allbinary.business.user.role
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
; from java.io.Serializable import Serializable
(defclass BasicUserRole [object]
  (defn _init_fields [self]
    (when (not-in "m_int_RoleId" (vars self))
      (setv self.m_int_RoleId 0))
    (when (not-in "role" (vars self))
      (setv self.role None))
    (when (not-in "displayValue" (vars self))
      (setv self.displayValue None))
    (when (not-in "sessionTimeout" (vars self))
      (setv self.sessionTimeout 0))
    (when (not-in "sessionInactivityTimeout" (vars self))
      (setv self.sessionInactivityTimeout 0))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 4)
        (__class__._constructor4 self #* args)
      (= (len args) 5)
        (__class__._constructor5 self #* args))
    None)
  (defn _constructor4 [self aRole a_int_RoleId aSessionTimeout aSessionInactivityTimeout]
    (__class__._constructor5 self aRole aRole a_int_RoleId aSessionTimeout aSessionInactivityTimeout)
    None)
  (defn _constructor5 [self aRole aDisplayValue a_int_RoleId aSessionTimeout aSessionInactivityTimeout]
    (import org.allbinary.business.user.role.BasicUserRoles [BasicUserRoles])
    (__class__._init_fields self)
    (setv self.m_int_RoleId a_int_RoleId)
    (setv self.role aRole)
    (setv self.displayValue aDisplayValue)
    (setv self.sessionTimeout aSessionTimeout)
    (setv self.sessionInactivityTimeout aSessionInactivityTimeout)
    (. (BasicUserRoles.getInstance) roleVector (add self))
    None)
  (defn getRoleId [self]
    (return self.m_int_RoleId))
  (defn getRole [self]
    (return self.role))
  (defn getSessionTimeout [self]
    (return self.sessionTimeout))
  (defn getSessionInactivityTimeout [self]
    (return self.sessionInactivityTimeout))
  (defn equals [self basicUserRole]
    (when (= (self.getRoleId) (basicUserRole.getRoleId))
      (return True))
    (return False))
  (defn __eq__ [self other]
    (return (self.equals other)))
  (setv __hash__ object.__hash__)
  (defn toString [self]
    (return (self.getRole)))
  (defn __str__ [self]
    (return (self.toString))))


