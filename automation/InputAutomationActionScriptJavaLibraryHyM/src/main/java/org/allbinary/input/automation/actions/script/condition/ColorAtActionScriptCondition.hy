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
; package org.allbinary.input.automation.actions.script.condition
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition [BasicProfileActionScriptCondition])
(import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionInterface [ColorAtActionScriptConditionInterface])
(defclass [java_inherited_overloads] ColorAtActionScriptCondition [#* (java_bases BasicProfileActionScriptCondition ColorAtActionScriptConditionInterface)]
  (setv #^ str NAME "If Color At")
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "colorAtActionScriptConditionJPanel" None))
    (. (vars self) (setdefault "point" None))
    (. (vars self) (setdefault "colorRangeInterface" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.media.image.analysis.ColorRange [ColorRange])
    (import org.allbinary.media.image.analysis.ColorRangeInterface [ColorRangeInterface])
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "colorAtActionScriptConditionJPanel" (vars self))
      (setv self.colorAtActionScriptConditionJPanel None))
    (when (not-in "point" (vars self))
      (setv self.point None))
    (setv self.colorRangeInterface (ColorRange))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn _constructor1 [self node]
    (__class__._java_defaults self)
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.data.tree.dom.DomNodeHelper [DomNodeHelper])
    (import org.allbinary.data.tree.dom.DomSearchHelper [DomSearchHelper])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (. (super) (__init__ ColorAtActionScriptCondition.NAME node))
    (__class__._init_fields self)
    (setv self.point (Point 0 0))
    (setv actionNode (DomSearchHelper.getNode ColorAtActionScriptConditionData.NAME (node.getChildNodes)))
    (if (is-not actionNode None)
      (do
        (setv nodeList (actionNode.getChildNodes))
        (for [index (range 0 (nodeList.getLength))]
          (setv childNode (nodeList.item index))
          (cond
            (= (. (childNode.getNodeName) (compareTo ColorAtActionScriptConditionData.LOCATION_X)) 0)
              (do
                (setv locationX (DomNodeHelper.getTextNodeValue childNode))
                (setv self.point.x (str locationX)))
            (= (. (childNode.getNodeName) (compareTo ColorAtActionScriptConditionData.LOCATION_Y)) 0)
              (do
                (setv locationY (DomNodeHelper.getTextNodeValue childNode))
                (setv self.point.y (str locationY)))
            (= (. (childNode.getNodeName) (compareTo ColorAtActionScriptConditionData.MIN_RED)) 0)
              (do
                (setv string (DomNodeHelper.getTextNodeValue childNode))
                (. (self.getColorRangeInterface) (setMinRed (str string))))
            (= (. (childNode.getNodeName) (compareTo ColorAtActionScriptConditionData.MAX_RED)) 0)
              (do
                (setv string (DomNodeHelper.getTextNodeValue childNode))
                (. (self.getColorRangeInterface) (setMaxRed (str string))))
            (= (. (childNode.getNodeName) (compareTo ColorAtActionScriptConditionData.MIN_GREEN)) 0)
              (do
                (setv string (DomNodeHelper.getTextNodeValue childNode))
                (. (self.getColorRangeInterface) (setMinGreen (str string))))
            (= (. (childNode.getNodeName) (compareTo ColorAtActionScriptConditionData.MAX_GREEN)) 0)
              (do
                (setv string (DomNodeHelper.getTextNodeValue childNode))
                (. (self.getColorRangeInterface) (setMaxGreen (str string))))
            (= (. (childNode.getNodeName) (compareTo ColorAtActionScriptConditionData.MIN_BLUE)) 0)
              (do
                (setv string (DomNodeHelper.getTextNodeValue childNode))
                (. (self.getColorRangeInterface) (setMinBlue (str string))))
            (= (. (childNode.getNodeName) (compareTo ColorAtActionScriptConditionData.MAX_BLUE)) 0)
              (do
                (setv string (DomNodeHelper.getTextNodeValue childNode))
                (. (self.getColorRangeInterface) (setMaxBlue (str string)))))))
      (raise (Exception "Color At Action Script Condition Node Null")))
    (self.init)
    None)
  (defn _constructor0 [self]
    (__class__._java_defaults self)
    (. (super) (__init__ ColorAtActionScriptCondition.NAME))
    (__class__._init_fields self)
    (setv self.point (Point 0 0))
    (self.init)
    None)
  (defn init [self]
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionJPanel [ColorAtActionScriptConditionJPanel])
    (setv self.colorAtActionScriptConditionJPanel (ColorAtActionScriptConditionJPanel self))
    None)
  (defn getPoint [self]
    (return self.point))
  (defn setPoint [self point]
    (setv self.point point)
    None)
  (defn showDialog [self]
    (. (self.colorAtActionScriptConditionJPanel.getColorAtActionJDialog) (setVisible True))
    None)
  (defn toHashMap [self]
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (hashMap.put ColorAtActionScriptConditionData.LOCATION_X (str (. (self.getPoint) x)))
    (hashMap.put ColorAtActionScriptConditionData.LOCATION_Y (str (. (self.getPoint) y)))
    (hashMap.put ColorAtActionScriptConditionData.MIN_RED (str (. (self.getColorRangeInterface) (getMinRed))))
    (hashMap.put ColorAtActionScriptConditionData.MAX_RED (str (. (self.getColorRangeInterface) (getMaxRed))))
    (hashMap.put ColorAtActionScriptConditionData.MIN_GREEN (str (. (self.getColorRangeInterface) (getMinGreen))))
    (hashMap.put ColorAtActionScriptConditionData.MAX_GREEN (str (. (self.getColorRangeInterface) (getMaxGreen))))
    (hashMap.put ColorAtActionScriptConditionData.MIN_BLUE (str (. (self.getColorRangeInterface) (getMinBlue))))
    (hashMap.put ColorAtActionScriptConditionData.MAX_BLUE (str (. (self.getColorRangeInterface) (getMaxBlue))))
    (self.logUtil.putF (+ "HashMap: " (str hashMap)) self "toHashMap()")
    (return hashMap))
  (defn toXmlNode [self document]
    (import org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptConditionData [ColorAtActionScriptConditionData])
    (import org.allbinary.data.tree.dom.ModDomHelper [ModDomHelper])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv node (java_super_call (super) "toXmlNode" document))
    (node.appendChild (ModDomHelper.createNodeWithValueNodes document ColorAtActionScriptConditionData.NAME (self.toHashMap)))
    (return node))
  (defn shouldProcess [self frame]
    (import org.allbinary.graphics.color.ColorCacheFactory [ColorCacheFactory])
    (import org.allbinary.graphics.color.ColorCacheable [ColorCacheable])
    (import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton [CapturedBufferedImagesCacheSingleton])
    (import org.allbinary.logic.util.cache.AutomaticCacheInterface [AutomaticCacheInterface])
    (import org.allbinary.media.image.cache.BufferedImageFrameCacheable [BufferedImageFrameCacheable])
    (setv capturedBufferedImageCacheable (. (CapturedBufferedImagesCacheSingleton.getInstance) (get (str frame))))
    (setv bufferedImage (capturedBufferedImageCacheable.getBufferedImage))
    (setv automaticCacheInterface (ColorCacheFactory.getInstance))
    (setv colorInteger (str (bufferedImage.getRGB (. (self.getPoint) x) (. (self.getPoint) y))))
    (setv colorCacheable (automaticCacheInterface.get colorInteger))
    (setv color (colorCacheable.getColor))
    (when (self.colorRangeInterface.isInRange color)
      (return (java_super_call (super) "shouldProcess" frame)))
    (return False))
  (defn log [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv message (str (. (StringMaker) (append "getPoint(): ") (append (str (self.getPoint))) (append (. (CommonSeps.getInstance) NEW_LINE)) (append (str (self.getColorRangeInterface))))))
    (self.logUtil.putF message self "log")
    None)
  (defn getColorRangeInterface [self]
    (import org.allbinary.media.image.analysis.ColorRangeInterface [ColorRangeInterface])
    (return self.colorRangeInterface))
  (defn setColorRangeInterface [self colorRangeInterface]
    (import org.allbinary.media.image.analysis.ColorRangeInterface [ColorRangeInterface])
    (setv self.colorRangeInterface colorRangeInterface)
    None))

; from java.awt.Color import Color
; from java.awt.Point import Point
; from java.awt.image.BufferedImage import BufferedImage
; from java.util.HashMap import HashMap
; from org.allbinary.data.tree.dom.DomNodeHelper import DomNodeHelper
; from org.allbinary.data.tree.dom.DomSearchHelper import DomSearchHelper
; from org.allbinary.data.tree.dom.ModDomHelper import ModDomHelper
; from org.allbinary.graphics.color.ColorCacheFactory import ColorCacheFactory
; from org.allbinary.graphics.color.ColorCacheable import ColorCacheable
; from org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton import CapturedBufferedImagesCacheSingleton
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.cache.AutomaticCacheInterface import AutomaticCacheInterface
; from org.allbinary.media.image.analysis.ColorRange import ColorRange
; from org.allbinary.media.image.analysis.ColorRangeInterface import ColorRangeInterface
; from org.allbinary.media.image.cache.BufferedImageFrameCacheable import BufferedImageFrameCacheable
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList

