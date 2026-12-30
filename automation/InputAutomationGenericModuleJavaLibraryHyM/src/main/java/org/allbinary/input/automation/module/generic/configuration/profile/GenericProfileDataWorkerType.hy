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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerTypeInterface [GenericProfileDataWorkerTypeInterface])
(defclass GenericProfileDataWorkerType [GenericProfileDataWorkerTypeInterface]
  (setv #^ HashMap hashMap None)
  (setv #^ GenericProfileDataWorkerType SAVED_CAPTURE None)
  (setv #^ GenericProfileDataWorkerType SCREEN_CAPTURE None)
  (setv #^ GenericProfileDataWorkerType COMPARISON None)
  (setv #^ GenericProfileDataWorkerType MOTION None)
  (defn _init_fields [self]
    (when (not-in "name" (vars self))
      (setv self.name None))
    None)
  (defn __init__ [self #^ str name]
    (__class__._init_fields self)
    (self.setName name)
    (GenericProfileDataWorkerType.hashMap.put (self.getName) self)
    None)
  (defn getName [self]
    (return self.name))
  (defn setName [self #^ str name]
    (setv self.name name)
    None)
  (defn toXmlNode [self #^ Document document]
    (import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerData [GenericProfileDataWorkerData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (ModDomHelper.createTextNode document GenericProfileDataWorkerData.NAME self.name))
    (return node))
  (defn toString [self]
    (return (+ "GenericProfileDataWorkerType: " (if (is-not (setx _js (self.getName)) None) _js "null"))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn [staticmethod] getInstance [#^ Node node]
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.w3c.dom.Node [Node])
    (setv name (DomNodeHelper.getTextNodeValue node))
    (return (GenericProfileDataWorkerType.hashMap.get name))))

; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.input.media.image.InputImageType import InputImageType
; from org.allbinary.logic.StdUtil import StdUtil
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
(defn _GenericProfileDataWorkerType_hashMap []
  (import java.util.HashMap [HashMap])
  (import org.allbinary.logic.StdUtil [StdUtil])
  (return (. (StdUtil.getInstance) (createHashMap))))

(lazy_static GenericProfileDataWorkerType "hashMap" _GenericProfileDataWorkerType_hashMap)
(defn _GenericProfileDataWorkerType_SAVED_CAPTURE []
  (import org.allbinary.input.automation.module.generic.configuration.profile.SavedCaptureGenericProfileDataWorkerType [SavedCaptureGenericProfileDataWorkerType])
  (return SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE))

(lazy_static GenericProfileDataWorkerType "SAVED_CAPTURE" _GenericProfileDataWorkerType_SAVED_CAPTURE)
(defn _GenericProfileDataWorkerType_SCREEN_CAPTURE []
  (import org.allbinary.input.media.image.InputImageType [InputImageType])
  (return (GenericProfileDataWorkerType (+ "Screen " (java_str (InputImageType.CAPTURE.getName))))))

(lazy_static GenericProfileDataWorkerType "SCREEN_CAPTURE" _GenericProfileDataWorkerType_SCREEN_CAPTURE)
(defn _GenericProfileDataWorkerType_COMPARISON []
  (import org.allbinary.input.media.image.InputImageType [InputImageType])
  (return (GenericProfileDataWorkerType (InputImageType.COMPARISON.getName))))

(lazy_static GenericProfileDataWorkerType "COMPARISON" _GenericProfileDataWorkerType_COMPARISON)
(defn _GenericProfileDataWorkerType_MOTION []
  (import org.allbinary.input.media.image.InputImageType [InputImageType])
  (return (GenericProfileDataWorkerType (InputImageType.MOTION.getName))))

(lazy_static GenericProfileDataWorkerType "MOTION" _GenericProfileDataWorkerType_MOTION)

