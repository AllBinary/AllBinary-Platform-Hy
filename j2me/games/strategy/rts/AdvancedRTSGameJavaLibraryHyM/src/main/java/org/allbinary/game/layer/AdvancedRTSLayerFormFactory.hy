; 
; AllBinary Open License Version 1 
; Copyright (c) 2006 AllBinary 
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
; package org.allbinary.game.layer
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.game.input.RTSLayerFormFactory [RTSLayerFormFactory])
(defclass [java_inherited_overloads] AdvancedRTSLayerFormFactory [RTSLayerFormFactory]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "scrollSelectionForm" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "scrollSelectionForm" (vars self))
      (setv self.scrollSelectionForm None))
    None)
  (defn __init__ [self #^ str label #^ ItemArraySingletonFactoryInterface itemArrayFactoryInterface]
    (__class__._java_defaults self)
    (import org.allbinary.game.layer.RTSScrollSelectionFormFactory [RTSScrollSelectionFormFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (import org.allbinary.graphics.form.item.ItemArraySingletonFactoryInterface [ItemArraySingletonFactoryInterface])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv scrollSelectionForm (ScrollSelectionForm.getNullScrollSelectionForm))
    (try
      (setv items (itemArrayFactoryInterface.getItems))
      (setv scrollSelectionForm (RTSScrollSelectionFormFactory.getInstance label items))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.CONSTRUCTOR e)))
    (setv self.scrollSelectionForm scrollSelectionForm)
    None)
  (defn getInstance [self #^ RTSLayer rtsLayer]
    (import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
    (return self.scrollSelectionForm)))

; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.graphics.form.ScrollSelectionForm import ScrollSelectionForm
; from org.allbinary.graphics.form.item.ItemArraySingletonFactoryInterface import ItemArraySingletonFactoryInterface

