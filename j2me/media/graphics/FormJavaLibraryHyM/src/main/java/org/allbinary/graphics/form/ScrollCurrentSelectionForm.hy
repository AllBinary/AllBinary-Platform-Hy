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
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(import org.allbinary.graphics.form.ScrollSelectionForm [ScrollSelectionForm])
(defclass [java_inherited_overloads] ScrollCurrentSelectionForm [#* (java_bases ScrollSelectionForm UpdateMyFontInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "moveForSmallScreen" False))
    (. (vars self) (setdefault "updateMyFontProcessor" None))
    (. (vars self) (setdefault "myFontProcessor" None))
    (. (vars self) (setdefault "processor" None))
    (. (vars self) (setdefault "preItemIndexDx" None))
    (. (vars self) (setdefault "dx" 0))
    (. (vars self) (setdefault "dy" 0))
    (. (vars self) (setdefault "maxWidth" 0))
    None)
  (defn _init_fields [self]
    (import org.allbinary.canvas.Processor [Processor])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (when (not-in "moveForSmallScreen" (vars self))
      (setv self.moveForSmallScreen False))
    (setv self.updateMyFontProcessor (UpdateMyFontProcessor self))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    (setv self.processor (Processor.getInstance))
    (setv self.preItemIndexDx (ItemIndexDx.getInstance))
    (when (not-in "dx" (vars self))
      (setv self.dx 0))
    (when (not-in "dy" (vars self))
      (setv self.dy 0))
    (setv self.maxWidth 0)
    None)
  (defn __init__ [self title items formPaintableFactory border adjustedExtraBorder moveForSmallScreen backgroundBasicColor foregroundBasicColor]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (. (super) (__init__ title items formPaintableFactory border adjustedExtraBorder backgroundBasicColor foregroundBasicColor))
    (__class__._init_fields self)
    (setv self.moveForSmallScreen moveForSmallScreen)
    None)
  (defn init [self rectangle formType]
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import org.allbinary.graphics.form.VerticalFormProcessor [VerticalFormProcessor])
    (import org.allbinary.graphics.form.VerticalItemIndexDx [VerticalItemIndexDx])
    (import org.allbinary.graphics.form.HorizontalFormProcessor [HorizontalFormProcessor])
    (import org.allbinary.graphics.form.HorizontalItemIndexDx [HorizontalItemIndexDx])
    (import org.allbinary.graphics.form.TempHorizontalFormProcessor [TempHorizontalFormProcessor])
    (import org.allbinary.graphics.form.TempHorizontalItemIndexDx [TempHorizontalItemIndexDx])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (java_super_call (super) "init" rectangle formType)
    (setv formTypeFactory (FormTypeFactory.getInstance))
    (cond
      (= formType formTypeFactory.TEMP_HORIZONTAL_FORM)
        (do
          (setv self.processor (TempHorizontalFormProcessor self))
          (setv self.preItemIndexDx (TempHorizontalItemIndexDx self)))
      (= formType formTypeFactory.HORIZONTAL_FORM)
        (do
          (setv self.processor (HorizontalFormProcessor self))
          (setv self.preItemIndexDx (HorizontalItemIndexDx self)))
      (= formType formTypeFactory.VERTICAL_CENTER_FORM)
        (do
          (setv self.processor (VerticalFormProcessor self))
          (setv self.preItemIndexDx (VerticalItemIndexDx self)))
      (= formType formTypeFactory.NULL_FORM_TYPE)
        None
      True
        (self.logUtil.putF formTypeFactory.UNK self self.commonStrings.INIT))
    (setv self.myFontProcessor self.updateMyFontProcessor)
    None)
  (defn updateMeasurement [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn processTempHorizontalForm [self]
    (setv self.dx (+ (- self.x 30) (>> (self.rectangle.getWidth) 1)))
    (setv self.dy self.y)
    None)
  (defn processHorizontalForm [self]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv size (self.size))
    (setv totalWidth 0)
    (setv item None)
    (for [index (range 0 size)]
      (setv item (self.get index))
      (+= totalWidth (+ (item.getMinimumWidth) self.border)))
    (setv self.dx (- (+ self.x (>> (self.rectangle.getWidth) 1)) (>> (int totalWidth) (& (int 1) 31))))
    (setv self.dy (+ self.y (>> (self.rectangle.getHeight) 1)))
    (when self.moveForSmallScreen
      (setv maxTitleHeight 175)
      (when (< self.dy maxTitleHeight)
        (setv self.dy maxTitleHeight)))
    None)
  (defn processVerticalForm [self]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (setv totalHeight 0)
    (setv size (self.size))
    (setv item2 None)
    (for [index (range 0 size)]
      (setv item2 (self.get index))
      (when (< self.maxWidth (item2.getMinimumWidth))
        (setv self.maxWidth (item2.getMinimumWidth)))
      (+= totalHeight (+ (item2.getMinimumHeight) self.border)))
    (setv self.dx (java_divide (- (self.rectangle.getWidth) self.maxWidth) 2))
    (if (> (self.size) 0)
      (do
        (setv self.dy (+ self.y (java_divide (- (self.rectangle.getHeight) totalHeight) 2)))
        (when self.moveForSmallScreen
          (setv maxTitleHeight 175)
          (when (< self.dy maxTitleHeight)
            (setv self.dy maxTitleHeight))))
      (setv self.dy self.y))
    None)
  (defn getXTempHorizontalForm [self index item dx dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (self.getDiffX item)))
  (defn getXHorizontalForm [self index item dx dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return 0))
  (defn getXVerticalForm [self index item dx dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (+ (self.getDiffX item) self.halfBorder)))
  (defn getDiffX [self item]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (>> (- self.maxWidth (item.getMinimumWidth)) 1)))
  (defn getDx [self]
    (return self.dx))
  (defn getDy [self]
    (return self.dy))
  (defn paint [self graphics]
    (import org.allbinary.graphics.form.FormTypeFactory [FormTypeFactory])
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (try
      (self.processor.process)
      (setv delta 0)
      (setv deltaX (self.getDx))
      (setv deltaY (self.getDy))
      (setv size (self.size))
      (setv formTypeFactory (FormTypeFactory.getInstance))
      (setv item None)
      (for [index (range 0 size)]
        (setv item (self.get index))
        (setv diffX (self.preItemIndexDx.getDx index item self.dx self.dy))
        (if (= index (self.getSelectedIndex))
          (do
            (setv delta (self.paintItem graphics index item (+ deltaX diffX) deltaY))
            (self.paintable.paint graphics index (+ deltaX diffX) deltaY))
          (do
            (setv delta (self.paintUnselectedItem graphics index item (+ deltaX diffX) deltaY))
            (self.paintable.paint graphics index (+ deltaX diffX) deltaY)))
        (cond
          (= self.formType formTypeFactory.TEMP_HORIZONTAL_FORM)
            None
          (= self.formType formTypeFactory.HORIZONTAL_FORM)
            (setv deltaX delta)
          (= self.formType formTypeFactory.VERTICAL_CENTER_FORM)
            (setv deltaY delta)
          True
            (raise (Exception formTypeFactory.UNK))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.canvasStrings.PAINT e)))
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.canvas.Processor import Processor
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem
(import org.allbinary.graphics.form.ItemIndexDx [ItemIndexDx])

