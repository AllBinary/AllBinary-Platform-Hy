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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
(defclass SelectionTool [GraphicItemInterface]
  (setv #^ str NAME "Selection Tool")
  (defn _init_fields [self]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "canvasJPanel" (vars self))
      (setv self.canvasJPanel None))
    (setv self.active True)
    (when (not-in "controlIdDown" (vars self))
      (setv self.controlIdDown False))
    (setv self.rectColor (Color (int (. (BasicColorFactory.getInstance) RED))))
    (setv self.startPoint (. (PointFactory.getInstance) ZERO_ZERO))
    (setv self.endPoint self.startPoint)
    None)
  (defn __init__ [self #^ CanvasJPanel canvasJPanel]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (__class__._init_fields self)
    (setv self.canvasJPanel canvasJPanel)
    None)
  (defn setColor [self #^ Color color]
    None)
  (defn getTreeNode [self]
    (return None))
  (defn getPointsInterface [self]
    (return None))
  (defn setPointsInterface [self #^ Points points]
    None)
  (defn isValid [self]
    (return True))
  (defn isActive [self]
    (return self.active))
  (defn deactivate [self]
    None)
  (defn activate [self]
    None)
  (defn setFulcrumPoint [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    None)
  (defn translate [self #^ int x #^ int y]
    None)
  (defn setRotate [self #^ float theta]
    None)
  (defn addRotate [self #^ float theta]
    None)
  (defn setAngle [self #^ float angle]
    None)
  (defn addAngle [self #^ float angle]
    None)
  (defn getAngle [self]
    (return 0.0))
  (defn makeSelection [self]
    (import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem [LinesGraphicItem])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.math.RectangleCollisionPointUtil [RectangleCollisionPointUtil])
    (setv xRect (self.getXRect))
    (setv xRect2 (+ (abs (- (self.endPoint.getX) (self.startPoint.getX))) xRect))
    (setv yRect (self.getYRect))
    (setv yRect2 (+ (abs (- (self.endPoint.getY) (self.startPoint.getY))) yRect))
    (setv hashMap (self.canvasJPanel.getGraphicItemHashMap))
    (setv graphicItemArray (. (hashMap.keySet) (toArray)))
    (setv size (len graphicItemArray))
    (for [index (range 0 size)]
      (setv item (hashMap.get (get graphicItemArray index)))
      (when (= (item.getName) (LinesGraphicItem.getStaticName))
        (cond
          (RectangleCollisionPointUtil.allPointsInsideCell xRect yRect xRect2 yRect2 (. (item.getPointsInterface) (getPoints)) (self.canvasJPanel.getXPixelsPerWorkAreaPixel) (self.canvasJPanel.getYPixelsPerWorkAreaPixel))
            (do
              (item.setColor Color.YELLOW)
              (item.activate))
          (not self.controlIdDown)
            (do
              (item.setColor Color.WHITE)
              (item.deactivate)))))
    None)
  (defn getXRect [self]
    (setv xDiff (- (self.endPoint.getX) (self.startPoint.getX)))
    (setv xRect (self.startPoint.getX))
    (when (< xDiff 0)
      (setv xRect (self.endPoint.getX)))
    (return xRect))
  (defn getYRect [self]
    (setv yDiff (- (self.endPoint.getY) (self.startPoint.getY)))
    (setv yRect (self.startPoint.getY))
    (when (< yDiff 0)
      (setv yRect (self.endPoint.getY)))
    (return yRect))
  (defn paint [self #^ Graphics g #^ float canvasAngle #^ IntegerDimension dimension #^ int x #^ int y]
    (import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension [IntegerDimension])
    (g.setColor self.rectColor)
    (setv xRect (self.getXRect))
    (setv width (abs (- (self.endPoint.getX) (self.startPoint.getX))))
    (setv yRect (self.getYRect))
    (setv height (abs (- (self.endPoint.getY) (self.startPoint.getY))))
    (g.drawRect xRect yRect width height)
    None)
  (defn toDom [self #^ CanvasDom canvasDom]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom [CanvasDom])
    (import org.w3c.dom.Node [Node])
    (return None))
  (defn removePoint [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (return None))
  (defn addPoint [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    None)
  (defn getName [self]
    (return SelectionTool.NAME))
  (defn [staticmethod] getStaticName []
    (return SelectionTool.NAME))
  (defn mouseClicked [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    None)
  (defn mouseMoved [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    None)
  (defn mouseEntered [self #^ MouseEvent mouseEvent]
    None)
  (defn mouseExited [self #^ MouseEvent mouseEvent]
    None)
  (defn mousePressed [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    (import org.allbinary.graphics.j2me.workarea.tools.MouseStrings [MouseStrings])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (self.logUtil.putF self.commonStrings.START self (. (MouseStrings.getInstance) MOUSE_PRESSED))
    (setv self.startPoint (. (PointFactory.getInstance) (createXY (mouseEvent.getX) (mouseEvent.getY))))
    (setv self.endPoint self.startPoint)
    None)
  (defn mouseReleased [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    (import org.allbinary.graphics.j2me.workarea.tools.MouseStrings [MouseStrings])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (self.logUtil.putF self.commonStrings.START self (. (MouseStrings.getInstance) MOUSE_RELEASED))
    (setv self.endPoint (. (PointFactory.getInstance) (createXY (mouseEvent.getX) (mouseEvent.getY))))
    (setv self.active False)
    (self.makeSelection)
    None)
  (defn mouseDragged [self #^ MouseEvent mouseEvent #^ int xPixelsPerCell #^ int yPixelsPerCell]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (setv self.endPoint (. (PointFactory.getInstance) (createXY (mouseEvent.getX) (mouseEvent.getY))))
    None)
  (defn keyPressed [self #^ KeyEvent keyEvent]
    (when (= (keyEvent.getKeyCode) keyEvent.VK_CONTROL)
      (setv self.controlIdDown True))
    None)
  (defn keyReleased [self #^ KeyEvent keyEvent]
    (when (= (keyEvent.getKeyCode) keyEvent.VK_CONTROL)
      (setv self.controlIdDown False))
    None)
  (defn keyTyped [self #^ KeyEvent keyEvent]
    None)
  (defn duplicate [self]
    (return None)))

; from java.awt.Color import Color
; from java.awt.Graphics import Graphics
; from java.util.HashMap import HashMap
; from javax.swing.tree.MutableTreeNode import MutableTreeNode
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.j2me.workarea.canvas.CanvasDom import CanvasDom
; from org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel import CanvasJPanel
; from org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension import IntegerDimension
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.math.RectangleCollisionPointUtil import RectangleCollisionPointUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Node import Node
; from java.awt.event.KeyEvent import KeyEvent
; from java.awt.event.MouseEvent import MouseEvent

