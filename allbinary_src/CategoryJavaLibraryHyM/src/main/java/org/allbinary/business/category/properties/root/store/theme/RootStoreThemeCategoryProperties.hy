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
; package org.allbinary.business.category.properties.root.store.theme
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties [RootStoreCategoryProperties])
(defclass [java_inherited_overloads] RootStoreThemeCategoryProperties [RootStoreCategoryProperties]
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 2)
        (__class__.__jconstructor2 self #* args))
    None)
  (defn __jconstructor2 [self #* args]
    (cond
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "AbPath")))))
        (__class__._constructor2_1 self #* args)
      (and True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "TransformInfoInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "Node")))))
        (__class__._constructor2_2 self #* args)
      True
        (__class__._constructor2_3 self #* args))
    None)
  (defn _constructor1 [self #^ TransformInfoInterface transformInfoInterface]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    None)
  (defn _constructor2_1 [self #^ TransformInfoInterface transformInfoInterface #^ AbPath abPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface abPath))
    None)
  (defn _constructor2_2 [self #^ TransformInfoInterface transformInfoInterface #^ Node node]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__ transformInfoInterface node))
    None)
  (defn _constructor2_3 [self #^ TransformInfoInterface transformInfoInterface #^ HashMap categoryPropertiesHashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface categoryPropertiesHashMap))
    None)
  (defn initPath [self]
    (import org.allbinary.business.context.modules.storefront.StoreFrontFactory [StoreFrontFactory])
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS [FREEBLISKET_PATH_GLOBALS])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface [TransformInfoHttpStoreInterface])
    (setv transformInfoHttpStoreInterface self.transformInfoInterface)
    (setv storeFrontInterface (StoreFrontFactory.getInstance (transformInfoHttpStoreInterface.getStoreName)))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (stringBuffer.append (. (FREEBLISKET_PATH_GLOBALS.getInstance) XSLPATH))
    (stringBuffer.append (storeFrontInterface.getName))
    (stringBuffer.append (. (AbPathData.getInstance) SEPARATOR))
    (stringBuffer.append (. (FREEBLISKET_PATH_GLOBALS.getInstance) THEMEPATH))
    (setv abPath (AbPath (str stringBuffer) (. (StringUtil.getInstance) EMPTY_STRING)))
    (setv httpServletRequest (. (transformInfoHttpStoreInterface.getPageContext) (getRequest)))
    (setv self.webAppAbPath (AbPath (+ (java_str (httpServletRequest.getContextPath)) (if (is-not (setx _js (str abPath)) None) _js "null")) (. (StringUtil.getInstance) EMPTY_STRING)))
    (self.setRootFilePath (AbPath (+ (if (is-not (setx _js (URLGLOBALS.getMainPath)) None) _js "null") (if (is-not (setx _js (str abPath)) None) _js "null")) (. (StringUtil.getInstance) EMPTY_STRING)))
    None))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.context.modules.storefront.StoreFrontFactory import StoreFrontFactory
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.globals.FREEBLISKET_PATH_GLOBALS import FREEBLISKET_PATH_GLOBALS
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface import TransformInfoHttpStoreInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.w3c.dom.Node import Node

