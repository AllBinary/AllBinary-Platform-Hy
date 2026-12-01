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
; package org.allbinary.logic.visual.dhtml.style.color
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_divide])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass ColorsView [DomNodeInterface]
  (defn _init_fields [self]
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (setv self.commonPhoneStrings (CommonPhoneStrings.getInstance))
    (setv self.HEXRADIX 16)
    (setv self.MAX 255)
    (setv self.delta 20)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getColorNode [self document redIndex greenIndex blueIndex]
    (import org.allbinary.logic.visual.dhtml.style.color.ColorData [ColorData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv hexColorStringBuffer (StringMaker))
    (when (< redIndex self.HEXRADIX)
      (hexColorStringBuffer.append self.commonPhoneStrings.ZERO))
    (hexColorStringBuffer.append (Integer.toString redIndex self.HEXRADIX))
    (when (< greenIndex self.HEXRADIX)
      (hexColorStringBuffer.append self.commonPhoneStrings.ZERO))
    (hexColorStringBuffer.append (Integer.toString greenIndex self.HEXRADIX))
    (when (< blueIndex self.HEXRADIX)
      (hexColorStringBuffer.append self.commonPhoneStrings.ZERO))
    (hexColorStringBuffer.append (Integer.toString blueIndex self.HEXRADIX))
    (setv colorNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) NAME) (str hexColorStringBuffer)))
    (return colorNode))
  (defn toXmlNode [self document]
    (import org.allbinary.logic.visual.dhtml.style.color.ColorsData [ColorsData])
    (import org.allbinary.logic.visual.dhtml.style.color.ColorData [ColorData])
    (import org.allbinary.logic.visual.dhtml.style.color.ColorData [ColorData])
    (import org.allbinary.logic.visual.dhtml.style.color.ColorData [ColorData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (ModDomHelper.createNameValueNodes document (. (ColorsData.getInstance) NAME) "RGB Colors In Hex"))
    (setv blackNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) NAME) "000000"))
    (node.appendChild blackNode)
    (for [index (range 0 self.MAX self.delta)]
      (setv hexColorStringBuffer (StringMaker))
      (when (< index self.HEXRADIX)
        (hexColorStringBuffer.append self.commonPhoneStrings.ZERO))
      (hexColorStringBuffer.append (Integer.toString index self.HEXRADIX))
      (when (< index self.HEXRADIX)
        (hexColorStringBuffer.append self.commonPhoneStrings.ZERO))
      (hexColorStringBuffer.append (Integer.toString index self.HEXRADIX))
      (when (< index self.HEXRADIX)
        (hexColorStringBuffer.append self.commonPhoneStrings.ZERO))
      (hexColorStringBuffer.append (Integer.toString index self.HEXRADIX))
      (setv colorNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) NAME) (str hexColorStringBuffer)))
      (node.appendChild colorNode))
    (setv whiteNode (ModDomHelper.createNameValueNodes document (. (ColorData.getInstance) NAME) "FFFFFF"))
    (node.appendChild whiteNode)
    (for [blueIndex (range (int (/ self.MAX 2)) self.MAX self.delta)]
      (for [greenIndex (range 0 (int (/ self.MAX 2)) self.delta)]
        (for [redIndex (range 0 (int (/ self.MAX 2)) self.delta)]
          (node.appendChild (self.getColorNode document redIndex greenIndex blueIndex)))))
    (for [redIndex (range (int (/ self.MAX 2)) self.MAX self.delta)]
      (for [greenIndex (range 0 (int (/ self.MAX 2)) self.delta)]
        (for [blueIndex (range 0 (int (/ self.MAX 2)) self.delta)]
          (node.appendChild (self.getColorNode document redIndex greenIndex blueIndex)))))
    (for [greenIndex (range (int (/ self.MAX 2)) self.MAX self.delta)]
      (for [redIndex (range 0 (int (/ self.MAX 2)) self.delta)]
        (for [blueIndex (range 0 (int (/ self.MAX 2)) self.delta)]
          (node.appendChild (self.getColorNode document redIndex greenIndex blueIndex)))))
    (for [greenIndex (range 0 self.MAX (* 2 self.delta))]
      (for [redIndex (range 0 self.MAX (* 2 self.delta))]
        (for [blueIndex (range 0 self.MAX (* 2 self.delta))]
          (node.appendChild (self.getColorNode document redIndex greenIndex blueIndex)))))
    (return node)))

; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

