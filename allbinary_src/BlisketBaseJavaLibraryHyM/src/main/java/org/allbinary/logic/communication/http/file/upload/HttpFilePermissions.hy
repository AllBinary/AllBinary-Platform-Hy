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
; package org.allbinary.logic.communication.http.file.upload
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass HttpFilePermissions []
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "file" (vars self))
      (setv self.file None))
    (setv self.userRoles (BasicArrayListD))
    None)
  (defn __init__ [self #^ AbPath fullPath]
    (import org.allbinary.logic.communication.http.file.upload.FileUploadData [FileUploadData])
    (import org.allbinary.business.user.role.BasicUserRoleFactory [BasicUserRoleFactory])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (__class__._init_fields self)
    (setv self.file (AbFile.createAbFileFromAbPath (AbPath (fullPath.toFileSystemString) (. (FileUploadData.getInstance) FILE))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
      (self.logUtil.putF (+ "Loading Privileges: " (if (is-not (setx _js (fullPath.toFileSystemString)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    (when (java_predicate self "isFile")
      (self.userRoles.add (. (BasicUserRoleFactory.getInstance) ADMINISTRATOR)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) VIEWERROR))
      (self.logUtil.putF (+ "User Roles: " (java_str self.userRoles)) self self.commonStrings.CONSTRUCTOR))
    None)
  (defn isFile [self]
    (return (java_predicate self.file "isFile")))
  (defn getUserRoles [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.userRoles)))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.business.user.role.BasicUserRoleFactory import BasicUserRoleFactory
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

