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
; package org.allbinary.image.gui
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] ImageJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "canvasStrings" None))
    (. (vars self) (setdefault "isDrawn" False))
    (. (vars self) (setdefault "bufferedImage" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.graphics.displayable.CanvasStrings [CanvasStrings])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.canvasStrings (CanvasStrings.getInstance))
    (setv self.isDrawn False)
    (when (not-in "bufferedImage" (vars self))
      (setv self.bufferedImage None))
    None)
  (defn __init__ [self #^ BufferedImage bufferedImage]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (setv self.bufferedImage bufferedImage)
    (self.setSize (self.bufferedImage.getWidth None) (self.bufferedImage.getHeight None))
    None)
  (defn paint [self #^ Graphics graphics]
    (when (not self.isDrawn)
      (self.logUtil.putF self.commonStrings.START self self.canvasStrings.PAINT)
      (graphics.drawImage self.bufferedImage 0 0 (self.bufferedImage.getWidth None) (self.bufferedImage.getHeight None) None)
      (setv self.isDrawn True))
    None)
  (defn initComponents [self]
    (setv layout (GroupLayout self))
    (self.setLayout layout)
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 400 32767)))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 300 32767)))
    None))

; from java.awt.Graphics import Graphics
; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.graphics.displayable.CanvasStrings import CanvasStrings
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from javax.swing.GroupLayout import GroupLayout

