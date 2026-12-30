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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass AuthenticationHelperUtil []
  (setv #^ AuthenticationHelperUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return AuthenticationHelperUtil.instance))
  (defn isAuthorized [self #^ AuthenticationHelper authenticationHelper #^ str filePath]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.business.user.role.BasicUserRole [BasicUserRole])
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.http.file.upload.HttpFilePermissions [HttpFilePermissions])
    (import org.allbinary.logic.communication.http.request.HttpRequestUtil [HttpRequestUtil])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
      (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) START)) None) _js "null") (if (is-not filePath None) filePath "null")) self "isAuthorized()"))
    (setv endIndex (. (HttpRequestUtil.getInstance) (getLastSeparatorIndex filePath)))
    (setv fullPath (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getWebappPath)) None) _js "null") (if (is-not (setx _js (java_substring filePath 0 endIndex)) None) _js "null")) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv downloadFilePermissions (HttpFilePermissions fullPath))
    (setv userRoles (downloadFilePermissions.getUserRoles))
    (setv userRole (authenticationHelper.getRole))
    (setv basicUserRole (userRole.getBasicUserRole))
    (if (userRoles.contains basicUserRole)
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF "Authorized" self "isAuthorized()"))
        (return True))
      (do
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEW))
          (self.logUtil.putF (+ "Not Authorized: " (if (is-not (setx _js (str basicUserRole)) None) _js "null")) self "isAuthorized()"))
        (return False)))
    None))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.role.BasicUserRole import BasicUserRole
; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.http.file.upload.HttpFilePermissions import HttpFilePermissions
; from org.allbinary.logic.communication.http.request.HttpRequestUtil import HttpRequestUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
(defn _AuthenticationHelperUtil_instance []
  (return (AuthenticationHelperUtil)))

(lazy_static AuthenticationHelperUtil "instance" _AuthenticationHelperUtil_instance)

