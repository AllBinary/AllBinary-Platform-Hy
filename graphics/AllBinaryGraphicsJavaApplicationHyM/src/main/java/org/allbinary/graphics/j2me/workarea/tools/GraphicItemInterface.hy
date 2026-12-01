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
; Java interface
(import __future__ [annotations])
(defclass GraphicItemInterface []
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn setColor [self color]
    (raise (NotImplementedError)))
  (defn getTreeNode [self]
    (raise (NotImplementedError)))
  (defn getPointsInterface [self]
    (raise (NotImplementedError)))
  (defn setPointsInterface [self points]
    (raise (NotImplementedError)))
  (defn isValid [self]
    (raise (NotImplementedError)))
  (defn isActive [self]
    (raise (NotImplementedError)))
  (defn deactivate [self]
    (raise (NotImplementedError)))
  (defn activate [self]
    (raise (NotImplementedError)))
  (defn setFulcrumPoint [self point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (NotImplementedError)))
  (defn translate [self x y]
    (raise (NotImplementedError)))
  (defn setRotate [self theta]
    (raise (NotImplementedError)))
  (defn addRotate [self theta]
    (raise (NotImplementedError)))
  (defn setAngle [self angle]
    (raise (NotImplementedError)))
  (defn addAngle [self angle]
    (raise (NotImplementedError)))
  (defn getAngle [self]
    (raise (NotImplementedError)))
  (defn paint [self g canvasAngle dimension x y]
    (import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension [IntegerDimension])
    (raise (NotImplementedError)))
  (defn toDom [self canvasDom]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom [CanvasDom])
    (import org.w3c.dom.Node [Node])
    (raise (NotImplementedError)))
  (defn removePoint [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (NotImplementedError)))
  (defn addPoint [self point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (raise (NotImplementedError)))
  (defn mouseClicked [self mouseEvent xPixelsPerCell yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn mouseEntered [self mouseEvent]
    (raise (NotImplementedError)))
  (defn mouseExited [self mouseEvent]
    (raise (NotImplementedError)))
  (defn mousePressed [self mouseEvent xPixelsPerCell yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn mouseReleased [self mouseEvent xPixelsPerCell yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn mouseDragged [self mouseEvent xPixelsPerCell yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn mouseMoved [self mouseEvent xPixelsPerCell yPixelsPerCell]
    (raise (NotImplementedError)))
  (defn keyPressed [self keyEvent]
    (raise (NotImplementedError)))
  (defn keyReleased [self keyEvent]
    (raise (NotImplementedError)))
  (defn keyTyped [self keyEvent]
    (raise (NotImplementedError)))
  (defn duplicate [self]
    (raise (NotImplementedError))))

; from java.awt.Color import Color
; from java.awt.Graphics import Graphics
; from javax.swing.tree.MutableTreeNode import MutableTreeNode
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.j2me.workarea.canvas.CanvasDom import CanvasDom
; from org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension import IntegerDimension
; from org.w3c.dom.Node import Node
; from java.awt.event.KeyEvent import KeyEvent
; from java.awt.event.MouseEvent import MouseEvent

