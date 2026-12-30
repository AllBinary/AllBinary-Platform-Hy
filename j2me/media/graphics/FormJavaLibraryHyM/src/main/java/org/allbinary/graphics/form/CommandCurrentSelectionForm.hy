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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.form.ScrollCurrentSelectionForm [ScrollCurrentSelectionForm])
(defclass [java_inherited_overloads] CommandCurrentSelectionForm [#* (java_bases ScrollCurrentSelectionForm UpdateMyFontInterface)]
  (setv #^ int BUTTON_GAP 3)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "commandFormColors" None))
    (. (vars self) (setdefault "selectedAnimationArray" None))
    (. (vars self) (setdefault "unSelectedAnimationArray" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.animation.Animation [Animation])
    (setv self.commandFormColors (CommandFormColors.getInstance))
    (setv self.selectedAnimationArray (* [None] 16))
    (setv self.unSelectedAnimationArray (* [None] 16))
    None)
  (defn centeredLeft [self #^ int width]
    (return (java_divide (- (self.rectangle.getMaxX) width) 2)))
  (defn getXVerticalForm [self #^ int index #^ ABCustomItem item #^ int dx #^ int dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv buttonWidth (- (+ (item.getMinimumWidth) self.border) CommandCurrentSelectionForm.BUTTON_GAP))
    (return (if (and (<= (setx _jw (+ (- (self.centeredLeft buttonWidth) dx) self.halfBorder CommandCurrentSelectionForm.BUTTON_GAP)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
  (defn getSelectedIndexForPointVerticalDx [self #^ int index #^ ABCustomItem item #^ int dx #^ int dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (self.centeredLeft (+ (item.getMinimumWidth) self.border))))
  (defn __init__ [self #^ str title #^ (get list ABCustomItem) items #^ int border #^ bool moveForSmallScreen #^ BasicColor backgroundBasicColor #^ BasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.form.ItemPaintableFactory [ItemPaintableFactory])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (super) (__init__ title items (ItemPaintableFactory.getInstance) border (- 3) moveForSmallScreen backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (self.initAnimations)
    (self.addAll items)
    None)
  (defn updateMeasurement [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.updateAll graphics (self.getAllitems))
    (java_super_call (super) "updateMeasurement" graphics)
    None)
  (defn initAnimations [self]
    (import org.allbinary.animation.Animation [Animation])
    (import org.allbinary.animation.NullAnimationFactory [NullAnimationFactory])
    (setv nullAnimation (. (NullAnimationFactory.getFactoryInstance) (getInstance 0)))
    (setv index (len self.selectedAnimationArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv (get self.selectedAnimationArray index) nullAnimation))
    (setv index (len self.unSelectedAnimationArray))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (setv (get self.unSelectedAnimationArray index) nullAnimation))
    None)
  (defn addAll [self #^ (get list ABCustomItem) items]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv index (len items))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (self.addAt index (get items index)))
    None)
  (defn addAt [self #^ int index #^ ABCustomItem item]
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
    (setv adjustedBorder CommandCurrentSelectionForm.BUTTON_GAP)
    (setv offset (if (and (<= (setx _jw (- (if (and (<= (setx _jw (+ self.halfBorder adjustedBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv rectWidth (if (and (<= (setx _jw (- (+ width self.border) adjustedBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv rectHeight (if (and (<= (setx _jw (- (+ height self.border) adjustedBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (if (or (java_predicate J2MEUtil "isJ2ME") (java_predicate J2MEUtil "isHTML"))
      (self.selectedAnimationArray.__setitem__ index (RectangleAdjustedAnimation rectWidth rectHeight offset offset selectedButtonColor))
      (self.selectedAnimationArray.__setitem__ index (RectangleFilledAdjustedAnimation rectWidth rectHeight offset offset selectedButtonColor)))
    (setv adjustedBorder 4)
    (if (or (java_predicate J2MEUtil "isJ2ME") (java_predicate J2MEUtil "isHTML"))
      (self.unSelectedAnimationArray.__setitem__ index (RectangleAdjustedAnimation rectWidth rectHeight offset offset buttonColor))
      (self.unSelectedAnimationArray.__setitem__ index (RectangleFilledAdjustedAnimation rectWidth rectHeight offset offset buttonColor)))
    None)
  (defn updateAll [self #^ Graphics graphics #^ (get list ABCustomItem) items]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv index (len items))
    (while (>= (setx index (if (> index (- 1073741823)) (- index 1) (if (!= index (- 2147483648)) (- index 1) 2147483647))) 0)
      (. (get items index) (preMeasurement graphics))
      (self.updateAt index (get items index)))
    None)
  (defn updateAt [self #^ int index #^ ABCustomItem item]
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
    (setv adjustedBorder CommandCurrentSelectionForm.BUTTON_GAP)
    (setv offset (if (and (<= (setx _jw (- (if (and (<= (setx _jw (+ self.halfBorder adjustedBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv rectWidth (if (and (<= (setx _jw (- (+ width self.border) adjustedBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv rectHeight (if (and (<= (setx _jw (- (+ height self.border) adjustedBorder)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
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
  (defn append [self #^ ABCustomItem item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv result (java_super_call (super) "append" item))
    (self.addAt result item)
    (return result))
  (defn delete [self #^ int itemNum]
    (java_super_call (super) "delete" itemNum)
    None)
  (defn deleteAll [self]
    (self.initAnimations)
    (java_super_call (super) "deleteAll")
    None)
  (defn insert [self #^ int itemNum #^ ABCustomItem item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (java_super_call (super) "insert" itemNum item)
    None)
  (defn set [self #^ int itemNum #^ ABCustomItem item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (java_super_call (super) "set" itemNum item)
    None)
  (defn paint [self #^ Graphics graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (java_super_call (super) "paint" graphics)
    None)
  (defn paintButton [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int x #^ int y #^ BasicColor buttonBasicColor]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv offset (if (and (<= (setx _jw (+ self.halfBorder CommandCurrentSelectionForm.BUTTON_GAP)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv width (- (+ (item.getMinimumWidth) self.border) CommandCurrentSelectionForm.BUTTON_GAP))
    (setv height (- (+ (item.getMinimumHeight) self.border) CommandCurrentSelectionForm.BUTTON_GAP))
    (graphics.setColor (int buttonBasicColor))
    (graphics.fillRect (if (and (<= (setx _jw (- x offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- y offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) width height)
    (graphics.setColor (int (self.commandFormColors.getTextBasicColor)))
    (graphics.drawRect (if (and (<= (setx _jw (- x offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (if (and (<= (setx _jw (- y offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) width height)
    (item.paintUnselected graphics (+ (if (and (<= (setx _jw (- x offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (>> (- width (. (graphics.getFont) (stringWidth (item.getLabel)))) 1)) (+ (if (and (<= (setx _jw (- y offset)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (>> (- height (item.getMinimumHeight)) 1)))
    (return (self.scrollSelectionFormFormTypeItemIndexPaintable.paint graphics index item x y)))
  (defn paintItem [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (when (java_predicate self.commandFormColors "isSet")
      (return (self.paintButton graphics index item x y (self.commandFormColors.getSelectedButtonBasicColor))))
    (. (get self.selectedAnimationArray index) (paintXY graphics x y))
    (return (java_super_call (super) "paintItem" graphics index item x y)))
  (defn paintUnselectedItem [self #^ Graphics graphics #^ int index #^ ABCustomItem item #^ int x #^ int y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (when (java_predicate self.commandFormColors "isSet")
      (return (self.paintButton graphics index item x y (self.commandFormColors.getButtonBasicColor))))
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
(import org.allbinary.graphics.form.CommandFormColors [CommandFormColors])

