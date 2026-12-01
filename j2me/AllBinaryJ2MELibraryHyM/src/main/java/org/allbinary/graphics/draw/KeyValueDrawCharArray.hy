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
; package org.allbinary.graphics.draw
(import __future__ [annotations])
(import org.allbinary.graphics.font.UpdateMyFontInterface [UpdateMyFontInterface])
(defclass KeyValueDrawCharArray [UpdateMyFontInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.java.character.CharArrayFactory [CharArrayFactory])
    (import org.allbinary.graphics.font.UpdateMyFontProcessor [UpdateMyFontProcessor])
    (setv self.myFontProcessor (UpdateMyFontProcessor self))
    (when (not-in "LABEL" (vars self))
      (setv self.LABEL None))
    (when (not-in "labelX" (vars self))
      (setv self.labelX 0))
    (when (not-in "valueX" (vars self))
      (setv self.valueX 0))
    (setv self.value (. (CharArrayFactory.getInstance) (getZeroCharArray)))
    (when (not-in "len_" (vars self))
      (setv self.len_ 0))
    None)
  (defn __init__ [self label x]
    (__class__._init_fields self)
    (setv self.LABEL label)
    (setv self.labelX x)
    None)
  (defn updateMeasurement [self graphics]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (import org.allbinary.graphics.font.MyFontProcessor [MyFontProcessor])
    (setv labelWidth (- (. (graphics.getFont) (stringWidth self.LABEL)) (len self.LABEL)))
    (setv self.valueX (+ labelWidth self.labelX))
    (setv self.myFontProcessor (MyFontProcessor.getInstance))
    None)
  (defn paint [self graphics y]
    (import javax.microedition.lcdui.Graphics [Graphics])
    (self.myFontProcessor.process graphics)
    (graphics.drawString self.LABEL self.labelX y 0)
    (graphics.drawChars self.value 0 self.len_ self.valueX y 0)
    None)
  (defn update [self value len_]
    (setv self.value value)
    (setv self.len_ len_)
    None))

; from javax.microedition.lcdui.Graphics import Graphics
; from org.allbinary.logic.java.character.CharArrayFactory import CharArrayFactory
; from org.allbinary.graphics.font.MyFontProcessor import MyFontProcessor
; from org.allbinary.graphics.font.UpdateMyFontProcessor import UpdateMyFontProcessor

