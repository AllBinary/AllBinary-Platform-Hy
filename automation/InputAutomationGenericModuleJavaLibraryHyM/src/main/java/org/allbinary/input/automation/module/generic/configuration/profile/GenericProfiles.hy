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
; package org.allbinary.input.automation.module.generic.configuration.profile
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(import org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface [DomDocumentMappingInterface])
(defclass GenericProfiles [#* (java_bases DomNodeInterface DomDocumentMappingInterface)]
  (setv #^ str DEFAULT_PROFILES_PATH "./modules/configs/profiles/")
  (setv #^ str DEFAULT_PROFILE_ACTIONS_PATH None)
  (setv #^ str DEFAULT_FILE None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "hashMap" (vars self))
      (setv self.hashMap None))
    (when (not-in "profilesDefaultListModelHelper" (vars self))
      (setv self.profilesDefaultListModelHelper None))
    (when (not-in "fileName" (vars self))
      (setv self.fileName None))
    None)
  (defn __init__ [self #^ str fileName]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfilesData [GenericProfilesData])
    (import java.io.File [File])
    (import java.io.FileInputStream [FileInputStream])
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.allbinary.input.automation.module.DefaultListModelHelper [DefaultListModelHelper])
    (import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData [GenericProfileActionData])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.NodeList [NodeList])
    (__class__._init_fields self)
    (setv self.fileName fileName)
    (setv self.profilesDefaultListModelHelper (DefaultListModelHelper))
    (setv self.hashMap (. (StdUtil.getInstance) (createHashMap)))
    (if (java_predicate (File fileName) "isFile")
      (do
        (setv bytes (* [0] 100000))
        (setv idFile (FileInputStream fileName))
        (setv length (idFile.read bytes))
        (setv data (java_new_string bytes))
        (setv endIndex (data.rfind ">"))
        (setv document ((getattr DomDocumentHelper "create_j1_2" DomDocumentHelper.create) (java_substring data 0 (if (and (<= (setx _jw (+ endIndex 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))
        (setv nodeList (document.getElementsByTagName GenericProfilesData.NAME))
        (self.logUtil.putF (+ "Number Of Profiles Specified: " (java_str (nodeList.getLength))) self "Contructor")
        (if (is-not nodeList None)
          (self.initProfiles (nodeList.item 0))
          (raise (Exception (+ (if (is-not GenericProfileActionData.NAME None) GenericProfileActionData.NAME "null") " Name Node Node Children"))))
        (self.logUtil.putF (+ "Loaded: " (str (self.hashMap.size)) " Configuration Profile Actions") self "Contructor"))
      (self.logUtil.putF (+ "No Generic Profile: " (if (is-not fileName None) fileName "null")) self "Contructor"))
    (. (self.getDefaultListModelHelper) (initDefaultModelList))
    None)
  (defn initProfiles [self #^ Node node]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileData [GenericProfileData])
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv nodeList (node.getChildNodes))
    (setv index 0)
    (while (< index (nodeList.getLength))
      (setv profileNameNode (nodeList.item index))
      (when (= (java_compare_to (profileNameNode.getNodeName) GenericProfileData.NAME) 0)
        (setv genericProfile (GenericProfile profileNameNode))
        (self.hashMap.put (genericProfile.getName) genericProfile)
        (. (self.getDefaultListModelHelper) (add (genericProfile.getName))))
      (+= index 1))
    None)
  (defn getDefaultListModelHelper [self]
    (import org.allbinary.input.automation.module.DefaultListModelHelper [DefaultListModelHelper])
    (return self.profilesDefaultListModelHelper))
  (defn get [self #^ str name]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv genericProfile (self.hashMap.get name))
    (when (is genericProfile None)
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF (+ "No Generic Profile Named: " (if (is-not name None) name "null") " availability was: " (java_str self.hashMap)) self commonStrings.GET))
    (return genericProfile))
  (defn add [self #^ str name]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile [GenericProfile])
    (self.hashMap.put name (GenericProfile name))
    (. (self.getDefaultListModelHelper) (add name))
    (. (self.getDefaultListModelHelper) (initDefaultModelList))
    (self.save)
    None)
  (defn remove [self #^ str name]
    (self.hashMap.remove name)
    (. (self.getDefaultListModelHelper) (remove name))
    (. (self.getDefaultListModelHelper) (initDefaultModelList))
    (self.save)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfilesData [GenericProfilesData])
    (import java.util.Set [Set])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (document.createElement GenericProfilesData.NAME))
    (setv set (self.hashMap.keySet))
    (setv nameArray (set.toArray))
    (setv size (len nameArray))
    (for [index (range 0 size)]
      (setv genericProfile (self.hashMap.get (get nameArray index)))
      (node.appendChild (genericProfile.toXmlNode document)))
    (return node))
  (defn toXmlDoc [self]
    (import org.allbinary.data.tree.dom.document.DomDocumentHelper [DomDocumentHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv document (DomDocumentHelper.create))
    (setv node (self.toXmlNode document))
    (document.appendChild node)
    (return document))
  (defn save [self]
    (import java.io.DataOutputStream [DataOutputStream])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (setv idFile (FileOutputStream self.fileName))
    (setv idOutData (DataOutputStream idFile))
    (setv documentString (XmlDocumentHelper.toString (self.toXmlDoc)))
    (idOutData.writeBytes documentString)
    None))

; from java.io.DataOutputStream import DataOutputStream
; from java.io.File import File
; from java.io.FileInputStream import FileInputStream
; from java.io.FileOutputStream import FileOutputStream
; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from org.allbinary.data.tree.dom.document.DomDocumentHelper import DomDocumentHelper
; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.input.automation.module.DefaultListModelHelper import DefaultListModelHelper
; from org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionData import GenericProfileActionData
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
(defn _GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATH []
  (return (+ (if (is-not GenericProfiles.DEFAULT_PROFILES_PATH None) GenericProfiles.DEFAULT_PROFILES_PATH "null") "actions/")))

(lazy_static GenericProfiles "DEFAULT_PROFILE_ACTIONS_PATH" _GenericProfiles_DEFAULT_PROFILE_ACTIONS_PATH)
(defn _GenericProfiles_DEFAULT_FILE []
  (return (+ (if (is-not GenericProfiles.DEFAULT_PROFILES_PATH None) GenericProfiles.DEFAULT_PROFILES_PATH "null") "profiles.xml")))

(lazy_static GenericProfiles "DEFAULT_FILE" _GenericProfiles_DEFAULT_FILE)

