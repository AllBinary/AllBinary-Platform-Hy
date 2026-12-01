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
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.form.ScrollCurrentSelectionForm [ScrollCurrentSelectionForm])
(defclass [java_inherited_overloads] CommandCurrentSelectionForm [#* (java_bases ScrollCurrentSelectionForm UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "selectedAnimationArray" None))
    (. (vars self) (setdefault "unSelectedAnimationArray" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.selectedAnimationArray (* [None] 16))
    (setv self.unSelectedAnimationArray (* [None] 16))
    None)
  (defn __init__ [self title items border moveForSmallScreen backgroundBasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.form.ItemPaintableFactory [ItemPaintableFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (super) (__init__ title items (ItemPaintableFactory.getInstance) border (- 3) moveForSmallScreen backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (self.initAnimations)
    (self.addAll items)
    None)
  (defn updateMeasurement [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.updateAll graphics (self.getAllitems))
    (java_super_call (super) "updateMeasurement" graphics)
    None)
  (defn initAnimations [self]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (setv nullAnimation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (setv index (len self.selectedAnimationArray))
    (while (>= (setx index (- index 1)) 0)
      (setv (get self.selectedAnimationArray index) nullAnimation))
    (setv index (len self.unSelectedAnimationArray))
    (while (>= (setx index (- index 1)) 0)
      (setv (get self.unSelectedAnimationArray index) nullAnimation))
    None)
  (defn addAll [self items]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv index (len items))
    (while (>= (setx index (- index 1)) 0)
      (self.addAt index (get items index)))
    None)
  (defn addAt [self index item]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.animation.vector.RectangleAdjustedAnimation [RectangleAdjustedAnimation])
    (import org.allbinary.animation.vector.RectangleFilledAdjustedAnimation [RectangleFilledAdjustedAnimation])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv basicColorFactory (BasicColorFactory.getInstance))
    (setv buttonColor basicColorFactory.TRANSPARENT_GREY)
    (setv selectedButtonColor basicColorFactory.TRANSPARENT_RED)
    (setv width (item.getMinimumWidth))
    (setv height (item.getMinimumHeight))
    (setv adjustedBorder 3)
    (setv offset (+ (- self.halfBorder) adjustedBorder))
    (setv rectWidth (- (+ width self.border) adjustedBorder))
    (setv rectHeight (- (+ height self.border) adjustedBorder))
    (if (or (java_predicate J2MEUtil "isJ2ME") (java_predicate J2MEUtil "isHTML"))
      (setv (get self.selectedAnimationArray index) (RectangleAdjustedAnimation rectWidth rectHeight offset offset selectedButtonColor))
      (setv (get self.selectedAnimationArray index) (RectangleFilledAdjustedAnimation rectWidth rectHeight offset offset selectedButtonColor)))
    (setv adjustedBorder 4)
    (if (or (java_predicate J2MEUtil "isJ2ME") (java_predicate J2MEUtil "isHTML"))
      (setv (get self.unSelectedAnimationArray index) (RectangleAdjustedAnimation rectWidth rectHeight offset offset buttonColor))
      (setv (get self.unSelectedAnimationArray index) (RectangleFilledAdjustedAnimation rectWidth rectHeight offset offset buttonColor)))
    None)
  (defn updateAll [self graphics items]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv index (len items))
    (while (>= (setx index (- index 1)) 0)
      (. (get items index) (preMeasurement graphics))
      (self.updateAt index (get items index)))
    None)
  (defn updateAt [self index item]
    (import org.allbinary.J2MEUtil [J2MEUtil])
    (import org.allbinary.animation.vector.RectangleAdjustedAnimation [RectangleAdjustedAnimation])
    (import org.allbinary.animation.vector.RectangleFilledAdjustedAnimation [RectangleFilledAdjustedAnimation])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv basicColorFactory (BasicColorFactory.getInstance))
    (setv buttonColor basicColorFactory.TRANSPARENT_GREY)
    (setv selectedButtonColor basicColorFactory.TRANSPARENT_RED)
    (setv width (item.getMinimumWidth))
    (setv height (item.getMinimumHeight))
    (setv adjustedBorder 3)
    (setv offset (+ (- self.halfBorder) adjustedBorder))
    (setv rectWidth (- (+ width self.border) adjustedBorder))
    (setv rectHeight (- (+ height self.border) adjustedBorder))
    (if (or (java_predicate J2MEUtil "isJ2ME") (java_predicate J2MEUtil "isHTML"))
      (do
        (setv rectangleAdjustedAnimation (get self.selectedAnimationArray index))
        (rectangleAdjustedAnimation.setWidth rectWidth)
        (rectangleAdjustedAnimation.setHeight rectHeight)
        (rectangleAdjustedAnimation.setOffsetX offset)
        (rectangleAdjustedAnimation.setOffsetY offset)
        (rectangleAdjustedAnimation.setBasicColorP selectedButtonColor))
      (do
        (setv rectangleAdjustedAnimation (get self.selectedAnimationArray index))
        (rectangleAdjustedAnimation.setWidth rectWidth)
        (rectangleAdjustedAnimation.setHeight rectHeight)
        (rectangleAdjustedAnimation.setOffsetX offset)
        (rectangleAdjustedAnimation.setOffsetY offset)
        (rectangleAdjustedAnimation.setBasicColorP selectedButtonColor)))
    (setv adjustedBorder 4)
    (if (or (java_predicate J2MEUtil "isJ2ME") (java_predicate J2MEUtil "isHTML"))
      (do
        (setv rectangleAdjustedAnimation (get self.unSelectedAnimationArray index))
        (rectangleAdjustedAnimation.setWidth rectWidth)
        (rectangleAdjustedAnimation.setHeight rectHeight)
        (rectangleAdjustedAnimation.setOffsetX offset)
        (rectangleAdjustedAnimation.setOffsetY offset)
        (rectangleAdjustedAnimation.setBasicColorP buttonColor))
      (do
        (setv rectangleAdjustedAnimation (get self.unSelectedAnimationArray index))
        (rectangleAdjustedAnimation.setWidth rectWidth)
        (rectangleAdjustedAnimation.setHeight rectHeight)
        (rectangleAdjustedAnimation.setOffsetX offset)
        (rectangleAdjustedAnimation.setOffsetY offset)
        (rectangleAdjustedAnimation.setBasicColorP buttonColor)))
    None)
  (defn getSelectedCommand [self]
    (import javax.microedition.lcdui.Command [Command])
    (import org.allbinary.graphics.form.item.CommandTextItem [CommandTextItem])
    (setv index (java_super_call (super) "getSelectedIndex"))
    (setv commandTextItem (self.get index))
    (return (commandTextItem.getCommand)))
  (defn append [self item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv result (java_super_call (super) "append" item))
    (self.addAt result item)
    (return result))
  (defn delete [self itemNum]
    (java_super_call (super) "delete" itemNum)
    None)
  (defn deleteAll [self]
    (self.initAnimations)
    (java_super_call (super) "deleteAll")
    None)
  (defn insert [self itemNum item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (java_super_call (super) "insert" itemNum item)
    None)
  (defn set [self itemNum item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (java_super_call (super) "set" itemNum item)
    None)
  (defn paint [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (java_super_call (super) "paint" graphics)
    None)
  (defn paintItem [self graphics index item x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (get self.selectedAnimationArray index) (paintXY graphics x y))
    (return (java_super_call (super) "paintItem" graphics index item x y)))
  (defn paintUnselectedItem [self graphics index item x y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (get self.unSelectedAnimationArray index) (paintXY graphics x y))
    (return (java_super_call (super) "paintUnselectedItem" graphics index item x y))))

; from javax.microedition.lcdui.Command import Command
; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.J2MEUtil import J2MEUtil
; from org.allbinary.animation.Animation import Animation
; from org.allbinary.animation.NullAnimationFactory import NullAnimationFactory
; from org.allbinary.animation.vector.RectangleAdjustedAnimation import RectangleAdjustedAnimation
; from org.allbinary.animation.vector.RectangleFilledAdjustedAnimation import RectangleFilledAdjustedAnimation
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.form.item.CommandTextItem import CommandTextItem
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem

