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
; package org.allbinary.business.user
(import __future__ [annotations])
(defclass NewUserFactory []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance_j0 []
    (import org.allbinary.business.user.modules.User [User])
    (return (User)))
  (defn [staticmethod] getInstance_j1 [transformInfoInterface]
    (import org.allbinary.business.user.CreateUserFactory [CreateUserFactory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface [TransformInfoHttpInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (setv httpTransformInfoInterface transformInfoInterface)
    (setv httpServletRequest (. (httpTransformInfoInterface.getPageContext) (getRequest)))
    (setv hashMap (. (RequestParams httpServletRequest) (toHashMap)))
    (setv role (. (httpTransformInfoInterface.getPropertiesHashMap) (get (str UserRoleData.NAME))))
    (hashMap.put (str UserRoleData.NAME) role)
    (return (CreateUserFactory.getInstance hashMap)))
  (defn [staticmethod] getInstance_j2 [httpServletRequest propertiesHashMap]
    (import org.allbinary.business.user.CreateUserFactory [CreateUserFactory])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.role.UserRoleData [UserRoleData])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (if (is-not propertiesHashMap None)
      (do
        (setv requestHashMap (. (RequestParams httpServletRequest) (toHashMap)))
        (setv roleString (propertiesHashMap.get (str UserRoleData.NAME)))
        (requestHashMap.put (str UserRoleData.NAME) roleString)
        (return (CreateUserFactory.getInstance requestHashMap)))
      (raise (Exception "Null HashMap")))
    None)
  (defn [staticmethod] getInstance [#* args]
    (return ((getattr NewUserFactory (+ "getInstance_j" (str (len args)))) #* args))))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.user.modules.User import User
; from org.allbinary.business.user.role.UserRoleData import UserRoleData
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface import TransformInfoHttpInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface

