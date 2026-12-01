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
; package org.allbinary.graphics.j2me.workarea.tools
(import __future__ [annotations])
(import math)
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import threading)
(import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
(defclass LinesGraphicItem [GraphicItemInterface]
  (setv #^ str RECT "rect")
  (setv #^ str ARC "arc")
  (setv #^ str STRING "string")
  (setv #^ str CHAR "char")
  (setv #^ str IMAGE "image")
  (setv #^ int item 0)
  (setv #^ str NAME "Line Tool")
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameInputStrings [GameInputStrings])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.gameInputStrings (GameInputStrings.getInstance))
    (when (not-in "treeNode" (vars self))
      (setv self.treeNode None))
    (when (not-in "pointTreeNodeVector" (vars self))
      (setv self.pointTreeNodeVector None))
    (when (not-in "currentMousePoint" (vars self))
      (setv self.currentMousePoint None))
    (when (not-in "fulcrumPoint" (vars self))
      (setv self.fulcrumPoint None))
    (setv self.active False)
    (setv self.theta 0.0)
    (setv self.color (Color (int (. (BasicColorFactory.getInstance) WHITE))))
    (when (not-in "points" (vars self))
      (setv self.points None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 0)
        (__class__._constructor0 self #* args)
      (= (len args) 1)
        (__class__._constructor1 self #* args))
    None)
  (defn _constructor0 [self]
    (import org.allbinary.graphics.j2me.workarea.tools.Points [Points])
    (__class__._init_fields self)
    (setv self.points (Points))
    (try
      (self.init)
      (setv self.active True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR e)))
    None)
  (defn _constructor1 [self linesNode]
    (import org.allbinary.graphics.j2me.workarea.tools.Points [Points])
    (import org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil [PointsDomUtil])
    (import org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil [PointsDomUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.dom.DomHelper [DomHelper])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Node [Node])
    (__class__._init_fields self)
    (setv self.points (Points))
    (self.init)
    (setv self.active False)
    (setv lineNodes (. (DomHelper.getInstance) (getWithoutTextNodes (linesNode.getChildNodes))))
    (setv numberOfLines (lineNodes.size))
    (for [index (range 0 numberOfLines)]
      (setv lineNode (lineNodes.get index))
      (setv pointNodes (. (DomHelper.getInstance) (getWithoutTextNodes (lineNode.getChildNodes))))
      (setv pointOneNode (. (DomHelper.getInstance) (searchNodeList (. (PointsDomUtil.getInstance) POINTONE) pointNodes)))
      (self.addPoint (pointOneNode.getChildNodes))
      (when (= index (- numberOfLines 1))
        (setv pointTwoNode (. (DomHelper.getInstance) (searchNodeList (. (PointsDomUtil.getInstance) POINTTWO) pointNodes)))
        (self.addPoint (pointTwoNode.getChildNodes))))
    (when (= numberOfLines 0)
      (raise (Exception "Lines node does not contain a line")))
    None)
  (defn init [self]
    (import org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil [PointsDomUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (setv self.treeNode (DefaultMutableTreeNode (+ (. (PointsDomUtil.getInstance) LINES) LinesGraphicItem.item)))
    (+= LinesGraphicItem.item 1)
    (self.points.init)
    (setv self.pointTreeNodeVector (BasicArrayListD))
    (setv self.fulcrumPoint (. (PointFactory.getInstance) (createXY 0 0)))
    None)
  (defn translate [self x y]
    (import org.allbinary.graphics.j2me.workarea.tools.Points [Points])
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.pipeline.BasicGraphicsPipeline [BasicGraphicsPipeline])
    (. (StatusFactory.getInstance) (setStatus (+ "Translating: " (str (self.points.getPoints)))))
    (setv basicGraphicsPipeline (BasicGraphicsPipeline (self.points.getPoints)))
    (basicGraphicsPipeline.translate x y)
    (setv self.points (Points))
    (self.points.addPoints (basicGraphicsPipeline.getMatrix))
    None)
  (defn setRotate [self theta]
    (while (> theta (* 2 math.pi))
      (-= theta (* 2 math.pi)))
    (while (< theta 0.0)
      (+= theta (* 2 math.pi)))
    (setv self.theta theta)
    None)
  (defn addRotate [self theta]
    (self.setRotate (+ self.theta theta))
    None)
  (defn setAngle [self angle]
    (self.setRotate (math.radians angle))
    None)
  (defn addAngle [self angle]
    (self.setRotate (+ self.theta (math.radians angle)))
    None)
  (defn getTreeNode [self]
    (return self.treeNode))
  (defn getName [self]
    (return LinesGraphicItem.NAME))
  (defn [staticmethod] getStaticName []
    (return LinesGraphicItem.NAME))
  (defn addPoint_j1_1 [self pointNodes]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addPoint_j1_1_unlocked") (__get__ self __class__)) pointNodes)))
    None)
  (defn _addPoint_j1_1_unlocked [self pointNodes]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.dom.DomHelper [DomHelper])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Node [Node])
    (import org.w3c.dom.NodeList [NodeList])
    (setv list_ (. (DomHelper.getInstance) (getWithoutTextNodes pointNodes)))
    (setv xNode (. (DomHelper.getInstance) (searchNodeList (. (PositionStrings.getInstance) X) list_)))
    (setv xTextNode (xNode.getFirstChild))
    (setv xInteger (int (xTextNode.getNodeValue)))
    (setv yNode (. (DomHelper.getInstance) (searchNodeList (. (PositionStrings.getInstance) Y) list_)))
    (setv yTextNode (yNode.getFirstChild))
    (setv yInteger (int (yTextNode.getNodeValue)))
    (setv point (. (PointFactory.getInstance) (createXY (int xInteger) (int yInteger))))
    (self.addPoint point)
    None)
  (defn addPoint_j1_2 [self point]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_addPoint_j1_2_unlocked") (__get__ self __class__)) point)))
    None)
  (defn _addPoint_j1_2_unlocked [self point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (. (self.points.getPoints) (add point))
    (self.logUtil.putF (str point) self "addPoint")
    (self.pointTreeNodeVector.add (DefaultMutableTreeNode (str point)))
    (self.treeNode.add (self.pointTreeNodeVector.get (- (self.pointTreeNodeVector.size) 1)))
    None)
  (defn addPoint [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "NodeList")))))
      (return ((. (get __class__.__dict__ "addPoint_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "addPoint_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "addPoint_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (addPoint #* args))))
  (defn removePoint [self]
    (with [self._lock]
      (return ((. (get __class__.__dict__ "_removePoint_unlocked") (__get__ self __class__)))))
    None)
  (defn _removePoint_unlocked [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv point None)
    (when (> (self.points.getSize) 0)
      (setv lastPoint (- (self.points.getSize) 1))
      (setv point (. (self.points.getPoints) (removeAt lastPoint)))
      (setv index (- (self.pointTreeNodeVector.size) 1))
      (when (> index 0)
        (self.treeNode.remove (self.pointTreeNodeVector.get index))
        (self.pointTreeNodeVector.remove index)))
    (return point))
  (defn isActive [self]
    (return self.active))
  (defn deactivate [self]
    (setv self.active False)
    None)
  (defn activate [self]
    (setv self.active True)
    None)
  (defn duplicatePoints [self list_]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv point (list_.get index))
      (when (is-not point None)
        (. (self.points.getPoints) (add (. (PointFactory.getInstance) (createXY (point.getX) (point.getY)))))
        (self.pointTreeNodeVector.add (DefaultMutableTreeNode (str point)))
        (self.treeNode.add (self.pointTreeNodeVector.get (- (self.pointTreeNodeVector.size) 1)))))
    None)
  (defn duplicate [self]
    (setv linesGraphicItem (LinesGraphicItem))
    (linesGraphicItem.duplicatePoints (self.points.getPoints))
    (linesGraphicItem.deactivate)
    (return linesGraphicItem))
  (defn getAngle [self]
    (return (math.degrees self.theta)))
  (defn setFulcrumPoint [self point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (setv self.fulcrumPoint point)
    None)
  (defn paint [self g canvasAngle dimension x y]
    (import org.allbinary.graphics.j2me.workarea.tools.PointsUtil [PointsUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension [IntegerDimension])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv graphics g)
      (graphics.setColor (self.getColor))
      (graphics.setStroke (BasicStroke x))
      (when (and (java_predicate self "isActive") (is-not self.currentMousePoint None))
        (. (self.points.getPoints) (add self.currentMousePoint)))
      (setv tempPointVector (. (PointsUtil.getInstance) (doTransforms (self.points.getPoints) canvasAngle (. (PointFactory.getInstance) (createXY (dimension.getWidth) (dimension.getHeight))))))
      (when (and (java_predicate self "isActive") (is-not self.currentMousePoint None))
        (setv self.currentMousePoint (. (self.points.getPoints) (removeAt (- (self.points.getSize) 1)))))
      (setv size (tempPointVector.size))
      (setv firstPoint None)
      (when (> size 0)
        (setv firstPoint (tempPointVector.get 0)))
      (for [index (range 1 size)]
        (setv secondPoint (tempPointVector.get index))
        (graphics.drawLine (- (* (firstPoint.getX) x) (int (/ x 4))) (- (* (firstPoint.getY) y) (int (/ y 4))) (- (* (secondPoint.getX) x) (int (/ x 4))) (- (* (secondPoint.getY) y) (int (/ y 4))))
        (setv firstPoint secondPoint))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "mouseMoved" e)))
    None)
  (defn toDom [self canvasDom]
    (import org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil [PointsDomUtil])
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom [CanvasDom])
    (import org.w3c.dom.Node [Node])
    (return (. (PointsDomUtil.getInstance) (toDom canvasDom (self.points.getPoints)))))
  (defn isValid [self]
    (return (java_predicate self.points "isValid")))
  (defn getPointsInterface [self]
    (return self.points))
  (defn setPointsInterface [self points]
    (setv self.points points)
    None)
  (defn getColor [self]
    (return self.color))
  (defn setColor [self color]
    (setv self.color color)
    None)
  (defn mouseClicked [self mouseEvent x y]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (try
      (setv mousePoint (. (PointFactory.getInstance) (createXY (. (mouseEvent.getPoint) x) (. (mouseEvent.getPoint) y))))
      (cond
        (= (& (mouseEvent.getModifiers) mouseEvent.BUTTON1_MASK) mouseEvent.BUTTON1_MASK)
          (do
            (setv point (. (PointFactory.getInstance) (createXY (java_divide (mousePoint.getX) x) (java_divide (mousePoint.getY) y))))
            (. (StatusFactory.getInstance) (setStatus (+ "Line Point Added: " (str point))))
            (self.addPoint point))
        (= (& (mouseEvent.getModifiers) mouseEvent.BUTTON3_MASK) mouseEvent.BUTTON3_MASK)
          (do
            (. (StatusFactory.getInstance) (setStatus "Line Point Removed"))
            (self.removePoint)))
      (setv self.currentMousePoint mousePoint)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "mouseMoved" e)))
    None)
  (defn mouseEntered [self mouseEvent]
    None)
  (defn mouseExited [self mouseEvent]
    None)
  (defn mousePressed [self mouseEvent xPixelsPerCell yPixelsPerCell]
    None)
  (defn mouseReleased [self mouseEvent xPixelsPerCell yPixelsPerCell]
    None)
  (defn mouseDragged [self mouseEvent xPixelsPerCell yPixelsPerCell]
    None)
  (defn mouseMoved [self mouseEvent x y]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (try
      (setv mousePoint (. (PointFactory.getInstance) (createXY (. (mouseEvent.getPoint) x) (. (mouseEvent.getPoint) y))))
      (setv point (. (PointFactory.getInstance) (createXY (java_divide (mousePoint.getX) x) (java_divide (mousePoint.getY) y))))
      (setv self.currentMousePoint point)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "mouseMoved" e)))
    None)
  (defn keyPressed [self keyEvent]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (try
      (setv keyCode (keyEvent.getKeyCode))
      (cond
        (= keyCode keyEvent.VK_ESCAPE)
          (do
            (. (StatusFactory.getInstance) (setStatus "Deactivated"))
            (self.deactivate))
        (= keyCode keyEvent.VK_UP)
          (self.translate 0 (- 1))
        (= keyCode keyEvent.VK_DOWN)
          (self.translate 0 1)
        (= keyCode keyEvent.VK_LEFT)
          (self.translate (- 1) 0)
        (= keyCode keyEvent.VK_RIGHT)
          (self.translate 1 0))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.gameInputStrings.KEY_PRESSED e)))
    None)
  (defn keyReleased [self keyEvent]
    None)
  (defn keyTyped [self keyEvent]
    None))

; from java.awt.Color import Color
; from java.awt.Graphics2D import Graphics2D
; from java.awt.BasicStroke import BasicStroke
; from java.awt.Graphics import Graphics
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from javax.swing.tree.DefaultMutableTreeNode import DefaultMutableTreeNode
; from javax.swing.tree.MutableTreeNode import MutableTreeNode
; from org.allbinary.dom.DomHelper import DomHelper
; from org.allbinary.game.input.GameInputStrings import GameInputStrings
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.j2me.StatusFactory import StatusFactory
; from org.allbinary.graphics.j2me.workarea.canvas.CanvasDom import CanvasDom
; from org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension import IntegerDimension
; from org.allbinary.graphics.pipeline.BasicGraphicsPipeline import BasicGraphicsPipeline
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.w3c.dom.Node import Node
; from org.w3c.dom.NodeList import NodeList
; from java.awt.event.KeyEvent import KeyEvent
; from java.awt.event.MouseEvent import MouseEvent

