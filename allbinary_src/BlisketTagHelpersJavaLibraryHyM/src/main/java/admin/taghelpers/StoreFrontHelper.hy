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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import admin.taghelpers.TagHelper [TagHelper])
(defclass [java_inherited_overloads] StoreFrontHelper [TagHelper]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "storeFrontInterface" None))
    (. (vars self) (setdefault "currentLocation" None))
    (. (vars self) (setdefault "currentHomeLocation" None))
    None)
  (defn _init_fields [self]
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    (when (not-in "currentLocation" (vars self))
      (setv self.currentLocation None))
    (when (not-in "currentHomeLocation" (vars self))
      (setv self.currentHomeLocation None))
    None)
  (defn __init__ [self hashMap pageContext]
    (__class__._java_defaults self)
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.context.modules.storefront.StoreFront [StoreFront])
    (import org.allbinary.business.context.modules.storefront.StoreFrontData [StoreFrontData])
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.string.regex.replace.Replace [Replace])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv storeName (hashMap.get (. (StoreFrontData.getInstance) NAME)))
    (if (is-not storeName None)
      (do
        (setv self.storeFrontInterface (StoreFrontFactory.getInstance storeName))
        (setv self.currentLocation (. (Replace (. (CommonSeps.getInstance) SPACE) "%20") (all (+ (self.storeFrontInterface.getCurrentHostName) (self.storeFrontInterface.getCurrentHostNamePath)))))
        (setv self.currentHomeLocation (. (Replace (. (CommonSeps.getInstance) SPACE) "%20") (all (+ (self.storeFrontInterface.getCurrentHomeHostName) (self.storeFrontInterface.getCurrentHomeHostNamePath))))))
      (do
        (setv stringUtil (StringUtil.getInstance))
        (setv self.storeFrontInterface (StoreFront))
        (setv self.currentLocation stringUtil.EMPTY_STRING)
        (setv self.currentHomeLocation stringUtil.EMPTY_STRING)))
    None)
  (defn getCurrentLocation [self]
    (return self.currentLocation))
  (defn getCurrentHomeLocation [self]
    (return self.currentHomeLocation)))

; from java.util.HashMap import HashMap
; from javax.servlet.jsp.PageContext import PageContext
; from org.allbinary.business.context.modules.storefront.StoreFront import StoreFront
; from org.allbinary.business.context.modules.storefront.StoreFrontData import StoreFrontData
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.string.regex.replace.Replace import Replace
; from org.allbinary.string.CommonSeps import CommonSeps

