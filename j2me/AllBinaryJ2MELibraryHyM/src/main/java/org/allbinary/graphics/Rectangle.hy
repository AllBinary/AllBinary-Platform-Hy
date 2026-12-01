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
; package org.allbinary.graphics
(import __future__ [annotations])
(defclass Rectangle []
  (defn _init_fields [self]
    (when (not-in "point" (vars self))
      (setv self.point None))
    (when (not-in "width" (vars self))
      (setv self.width 0))
    (when (not-in "height" (vars self))
      (setv self.height 0))
    None)
  (defn __init__ [self point width height]
    (__class__._init_fields self)
    (setv self.point point)
    (setv self.width width)
    (setv self.height height)
    None)
  (defn getPoint [self]
    (return self.point))
  (defn setPoint [self point]
    (setv self.point point)
    None)
  (defn getMaxX [self]
    (return (+ (self.point.getX) self.width)))
  (defn getMaxY [self]
    (return (+ (self.point.getY) self.height)))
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
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (str (self.getPoint)))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append (. (CommonLabels.getInstance) WIDTH_LABEL))
    (stringBuffer.appendint (self.getWidth))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append (. (CommonLabels.getInstance) HEIGHT_LABEL))
    (stringBuffer.appendint (self.getHeight))
    (stringBuffer.append " MaxX: ")
    (stringBuffer.appendint (self.getMaxX))
    (stringBuffer.append " MaxY: ")
    (stringBuffer.appendint (self.getMaxY))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps

