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
; package org.allbinary.business.user.modules.configuration
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass UserConfigurationInterfaceFactory []
  (setv #^ str configurationName "DefaultUserConfiguration")
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance_j1_1 [#^ Document document]
    (import org.allbinary.business.user.modules.configuration.UserConfigurationData [UserConfigurationData])
    (import org.allbinary.business.user.modules.configuration.UserConfigurationView [UserConfigurationView])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv configurationNode (DomSearchHelper.getNode UserConfigurationData.NAME (document.getChildNodes)))
    (return (. (UserConfigurationView configurationNode) (getUserConfigurationInterface))))
  (defn [staticmethod] getInstance_j1_2 [#^ UserRole userRole]
    (import org.allbinary.business.user.modules.configuration.UserConfigurationData [UserConfigurationData])
    (import org.allbinary.business.user.modules.configuration.UserConfigurationData [UserConfigurationData])
    (import org.allbinary.business.user.modules.configuration.UserConfigurationData [UserConfigurationData])
    (import org.allbinary.business.user.role.UserRole [UserRole])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.control.crypt.file.CryptFileReader [CryptFileReader])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.w3c.dom.Document [Document])
    (setv abPath (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (. (FREEBLISKET_PATH_GLOBALS.getInstance) USERCONFIGURATIONPATH)) None) _js "null")) (+ (if (is-not UserConfigurationInterfaceFactory.configurationName None) UserConfigurationInterfaceFactory.configurationName "null") (if (is-not (setx _js (str userRole)) None) _js "null") (if (is-not (setx _js (. (AbPathData.getInstance) EXTENSION_SEP)) None) _js "null") (if (is-not UserConfigurationData.UNCRYPTED_EXTENSION None) UserConfigurationData.UNCRYPTED_EXTENSION "null"))))
    (setv documentString (. (CryptFileReader UserConfigurationData.UNCRYPTED_EXTENSION UserConfigurationData.ENCRYPTED_EXTENSION) (get abPath)))
    (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) documentString))
    (return ((getattr UserConfigurationInterfaceFactory "getInstance_j1_1" UserConfigurationInterfaceFactory.getInstance) document)))
  (defn [staticmethod] getInstance_j0 []
    (import org.allbinary.business.user.modules.configuration.UserConfiguration [UserConfiguration])
    (return (UserConfiguration)))
  (defn [staticmethod] getInstance [#* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "Document")))))
      (return (UserConfigurationInterfaceFactory.getInstance_j1_1 #* args)))
    (when (= (len args) 1)
      (return (UserConfigurationInterfaceFactory.getInstance_j1_2 #* args)))
    (return ((getattr UserConfigurationInterfaceFactory (+ "getInstance_j" (str (len args)))) #* args))))

; from org.allbinary.business.user.role.UserRole import UserRole
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.control.crypt.file.CryptFileReader import CryptFileReader
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

