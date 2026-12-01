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
; package org.allbinary.media.image.cache
(import __future__ [annotations])
(defclass BufferedImageInfo []
  (defn _init_fields [self]
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    (when (not-in "type_" (vars self))
      (setv self.type_ 0))
    None)
  (defn __init__ [self width height type_]
    (__class__._init_fields self)
    (setv self.width width)
    (setv self.height height)
    (setv self.type_ type_)
    None)
  (defn getWidth [self]
    (return self.width))
  (defn setWidth [self width]
    (setv self.width width)
    None)
  (defn getHeight [self]
    (return self.height))
  (defn setHeight [self height]
    (setv self.height height)
    None)
  (defn getType [self]
    (return self.type_))
  (defn setType [self type_]
    (setv self.type_ type_)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv commonLabels (CommonLabels.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "BufferedImageInfo -")
    (stringBuffer.append commonLabels.WIDTH_LABEL)
    (stringBuffer.appendint (self.getWidth))
    (stringBuffer.append commonLabels.HEIGHT_LABEL)
    (stringBuffer.appendint (self.getHeight))
    (stringBuffer.append " Type: ")
    (stringBuffer.appendint (self.getType))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels

