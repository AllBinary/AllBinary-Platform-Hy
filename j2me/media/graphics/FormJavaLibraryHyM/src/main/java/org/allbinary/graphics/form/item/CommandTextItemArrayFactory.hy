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
; package org.allbinary.graphics.form.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass CommandTextItemArrayFactory []
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.list_ (BasicArrayListD))
    (when (not-in "visitorInterface" (vars self))
      (setv self.visitorInterface None))
    None)
  (defn __init__ [self #^ Visitor visitorInterface]
    (import org.allbinary.logic.util.visitor.Visitor [Visitor])
    (__class__._init_fields self)
    (setv self.visitorInterface visitorInterface)
    None)
  (defn getInstance [self #^ object vector #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (import org.allbinary.graphics.form.item.CommandTextItem [CommandTextItem])
    (import javax.microedition.lcdui.Command [Command])
    (import javax.microedition.lcdui.ImageItem [ImageItem])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.displayable.DisplayInfoSingleton [DisplayInfoSingleton])
    (import org.allbinary.graphics.form.ScreenInfo [ScreenInfo])
    (import org.allbinary.logic.VectorUtil [VectorUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv vectorUtil (VectorUtil.getInstance))
    (setv size (vectorUtil.getSize vector))
    (self.list_.clear)
    (setv textItem None)
    (setv priorityLimit 7)
    (setv displayInfo (DisplayInfoSingleton.getInstance))
    (setv isLargeEnoughDisplayForBigMenu (or (and (java_predicate displayInfo "isPortrait") (>= (displayInfo.getLastHeight) (. (ScreenInfo.getInstance) MEDIUM_WIDTH))) (and (not (java_predicate displayInfo "isPortrait")) (>= (displayInfo.getLastWidth) (. (ScreenInfo.getInstance) MEDIUM_WIDTH)))))
    (when (and (not isLargeEnoughDisplayForBigMenu) (> size 3))
      (setv priorityLimit 3))
    (setv command None)
    (for [index (range 0 size)]
      (setv command (vectorUtil.elementAt vector index))
      (when (< (command.getPriority) priorityLimit)
        (setv aBoolean (self.visitorInterface.visit command))
        (when aBoolean
          (setv textItem (CommandTextItem command ImageItem.LAYOUT_DEFAULT (. (StringUtil.getInstance) EMPTY_STRING) backgroundBasicColor foregroundBasicColor))
          (self.list_.add textItem))))
    (setv textItemArray (* [None] (self.list_.size)))
    (setv size2 (len textItemArray))
    (for [index (range 0 size2)]
      (setv (get textItemArray index) (get self.list_.objectArray index)))
    (return textItemArray)))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.ImageItem import ImageItem
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.displayable.DisplayInfoSingleton import DisplayInfoSingleton
; from org.allbinary.graphics.form.ScreenInfo import ScreenInfo
; from org.allbinary.logic.VectorUtil import VectorUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.logic.util.visitor.Visitor import Visitor
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

