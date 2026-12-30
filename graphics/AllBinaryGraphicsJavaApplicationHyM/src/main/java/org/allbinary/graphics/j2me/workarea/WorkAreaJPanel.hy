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
; package org.allbinary.graphics.j2me.workarea
(import __future__ [annotations])
(import time)
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
(import java.util.EventListener [EventListener])
(import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventListener [MyCanvasEventListener])
; from javax.swing.JPanel import JPanel
(import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface [WorkAreaJPanelInterface])
(defclass [java_inherited_overloads] WorkAreaJPanel [#* (java_bases JPanel WorkAreaJPanelInterface MyCanvasEventListener EventListener object)]
  (setv #^ Document document None)
  (setv _lock (threading.RLock))
  (defn _java_defaults [self]
    (. (vars self) (setdefault "lockObject" None))
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "canvasJPanelList" None))
    (. (vars self) (setdefault "canvasHolderJPanel" None))
    (. (vars self) (setdefault "name" None))
    (. (vars self) (setdefault "selectedFrame" 0))
    (. (vars self) (setdefault "propertiesJPanel" None))
    (. (vars self) (setdefault "workAreaJTreeJPanel" None))
    (. (vars self) (setdefault "isPlaying_field" False))
    (. (vars self) (setdefault "innerJPanel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.lockObject (* [None] 0))
    (setv self.logUtil (LogUtil.getInstance))
    (when (not-in "canvasJPanelList" (vars self))
      (setv self.canvasJPanelList None))
    (when (not-in "canvasHolderJPanel" (vars self))
      (setv self.canvasHolderJPanel None))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "selectedFrame" (vars self))
      (setv self.selectedFrame 0))
    (when (not-in "propertiesJPanel" (vars self))
      (setv self.propertiesJPanel None))
    (when (not-in "workAreaJTreeJPanel" (vars self))
      (setv self.workAreaJTreeJPanel None))
    (setv self.isPlaying_field False)
    (when (not-in "innerJPanel" (vars self))
      (setv self.innerJPanel None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 4)
        (__class__._constructor4 self #* args)
      (= (len args) 2)
        (__class__._constructor2 self #* args))
    None)
  (defn _constructor4 [self #^ str name #^ Dimension dimension #^ int x #^ int y]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel [WorkAreaJTreeJPanel])
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (. (super) (__init__))
    (__class__._init_fields self)
    (try
      (self.initComponents)
      (setv self.name name)
      (self.initMyComponents dimension)
      (setv self.workAreaJTreeJPanel (WorkAreaJTreeJPanel self.name))
      (setv canvasJPanel (CanvasJPanel self.workAreaJTreeJPanel (self.getSize) x y))
      (self.canvasJPanelList.add canvasJPanel)
      (setv self.selectedFrame 0)
      (self.propertiesJPanel.set self.workAreaJTreeJPanel)
      (self.canvasHolderJPanel.add canvasJPanel)
      (except [e Exception]
        (raise e)))
    None)
  (defn _constructor2 [self #^ WorkAreaDom workAreaDom #^ Dimension dimension]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom [CanvasDom])
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (import org.allbinary.log.LOGGING [LOGGING])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.w3c.dom.Node [Node])
    (. (super) (__init__))
    (__class__._init_fields self)
    (try
      (self.initComponents)
      (setv self.name (workAreaDom.getName))
      (self.initMyComponents dimension)
      (setv canvasNodeList (workAreaDom.getCanvasNodes))
      (setv numberOfFrames (canvasNodeList.size))
      (for [index (range 0 numberOfFrames)]
        (setv node (canvasNodeList.get index))
        (setv canvasJPanel (CanvasJPanel self.workAreaJTreeJPanel (self.getSize) (CanvasDom node)))
        (self.canvasJPanelList.add canvasJPanel))
      (setv self.selectedFrame 0)
      (self.canvasHolderJPanel.add (self.getCurrentFrame))
      (self.propertiesJPanel.set self.workAreaJTreeJPanel)
      (except [e Exception]
        (when (LOGGING.contains LOGGING.LOADINGERROR)
          (self.logUtil.put "Constructor Error" self "WorkAreaJPanel" e))
        (raise e)))
    None)
  (defn initMyComponents [self #^ Dimension dimension]
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel [WorkAreaJTreeJPanel])
    (import java.util.LinkedList [LinkedList])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService [MyCanvasEventService])
    (import org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel [PropertiesJPanel])
    (import org.allbinary.graphics.j2me.workarea.tools.ToolJPanel [ToolJPanel])
    (setv self.workAreaJTreeJPanel (WorkAreaJTreeJPanel self.name))
    (setv self.canvasHolderJPanel (JPanel))
    (self.canvasHolderJPanel.setSize dimension)
    (self.canvasHolderJPanel.setLayout (GridLayout 1 1))
    (self.setSize dimension)
    (setv self.canvasJPanelList (LinkedList))
    (setv gridBagLayout (GridBagLayout))
    (setv gridBagConstraints (GridBagConstraints))
    (self.innerJPanel.setLayout gridBagLayout)
    (setv gridBagConstraints.gridx 0)
    (setv gridBagConstraints.gridy 0)
    (setv gridBagConstraints.gridwidth 1)
    (setv gridBagConstraints.fill GridBagConstraints.BOTH)
    (setv gridBagConstraints.weightx 0.05)
    (setv gridBagConstraints.weighty 0.05)
    (setv toolJPanel (ToolJPanel))
    (gridBagLayout.setConstraints toolJPanel gridBagConstraints)
    (self.innerJPanel.add toolJPanel)
    (setv gridBagConstraints (GridBagConstraints))
    (setv gridBagConstraints.gridx 1)
    (setv gridBagConstraints.gridy 0)
    (setv gridBagConstraints.gridwidth 6)
    (setv gridBagConstraints.fill GridBagConstraints.BOTH)
    (setv gridBagConstraints.weightx 1)
    (setv gridBagConstraints.weighty 1)
    (gridBagLayout.setConstraints self.canvasHolderJPanel gridBagConstraints)
    (self.innerJPanel.add self.canvasHolderJPanel)
    (setv gridBagConstraints (GridBagConstraints))
    (setv gridBagConstraints.gridx 8)
    (setv gridBagConstraints.gridy 0)
    (setv gridBagConstraints.gridwidth GridBagConstraints.REMAINDER)
    (setv gridBagConstraints.fill GridBagConstraints.BOTH)
    (setv gridBagConstraints.weightx 0.1)
    (setv gridBagConstraints.weighty 0.1)
    (setv self.propertiesJPanel (PropertiesJPanel))
    (gridBagLayout.setConstraints self.propertiesJPanel gridBagConstraints)
    (self.innerJPanel.add self.propertiesJPanel)
    (MyCanvasEventService.addListener self)
    None)
  (defn getCanvasHashMap [self]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv canvasJPanelHashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv size (self.canvasJPanelList.size))
    (for [index (range 0 size)]
      (setv canvasJPanel (self.canvasJPanelList.get index))
      (canvasJPanelHashMap.put (canvasJPanel.getTreeNode) (int index)))
    (return canvasJPanelHashMap))
  (defn play [self]
    (with [(java_monitor self.lockObject)]
      (setv self.isPlaying_field True))
    None)
  (defn stop [self]
    (with [(java_monitor self.lockObject)]
      (setv self.isPlaying_field False))
    None)
  (defn isPlaying [self]
    (with [(java_monitor self.lockObject)]
      (return self.isPlaying_field))
    None)
  (defn getName [self]
    (return self.name))
  (defn setName [self #^ str value]
    (setv self.name value)
    None)
  (defn disableCanvas [self]
    (self.canvasHolderJPanel.removeAll)
    None)
  (defn enableCanvas [self]
    (self.canvasHolderJPanel.add (self.getCurrentFrame))
    None)
  (defn deselect [self]
    (java_super_call (super) "setVisible" False)
    None)
  (defn select_j0 [self]
    (java_super_call (super) "setVisible" True)
    (when (= (self.canvasHolderJPanel.getComponentCount) 1)
      (setv component (self.canvasHolderJPanel.getComponent 0))
      (when (is-not component None)
        (component.repaint)))
    None)
  (defn changeZoom [self #^ int factor]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (setv size (self.canvasJPanelList.size))
    (for [index (range 0 size)]
      (setv canvasJPanel (self.canvasJPanelList.get index))
      (. (canvasJPanel.getGrid) (setZoom (+ (. (canvasJPanel.getGrid) (getZoom)) factor))))
    None)
  (defn getCurrentFrame [self]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (return (self.canvasJPanelList.get self.selectedFrame)))
  (defn initDuplicate [self #^ CanvasJPanel newCanvasJPanel]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (when (is-not newCanvasJPanel None)
      (self.canvasJPanelList.add newCanvasJPanel)
      ((if (= (. (type self) __name__) "WorkAreaJPanel") (getattr self "select_j1_1" self.select) self.select) (if (and (<= (setx _jw (- (self.canvasJPanelList.size) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    None)
  (defn duplicate_j1_1 [self #^ MutableTreeNode treeNode]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (setv canvasJPanelHashMap (self.getCanvasHashMap))
    (when (canvasJPanelHashMap.containsKey treeNode)
      (setv frameInteger (canvasJPanelHashMap.get treeNode))
      (setv canvasJPanel (self.canvasJPanelList.get (int frameInteger)))
      (self.initDuplicate (canvasJPanel.duplicate)))
    None)
  (defn autoRotate [self #^ int increments #^ int totalAngle]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (setv incrementAngle (java_idiv totalAngle increments))
    (for [index (range 1 increments)]
      (setv canvasJPanel (self.getCurrentFrame))
      (setv newCanvasJPanel (canvasJPanel.duplicate))
      (newCanvasJPanel.setAngle (float (if (and (<= (setx _jw (* incrementAngle index)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
      (self.initDuplicate newCanvasJPanel))
    None)
  (defn explodeAll [self]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (setv canvasJPanel (self.getCurrentFrame))
    (canvasJPanel.explodeAll)
    None)
  (defn autoExplode_j2 [self #^ int numberOfFrames #^ int explodeType]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (for [index (range 1 numberOfFrames)]
      (setv canvasJPanel (self.getCurrentFrame))
      (setv newCanvasJPanel (canvasJPanel.duplicate))
      (newCanvasJPanel.explode (if (and (<= (setx _jw (+ index 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) explodeType)
      (self.initDuplicate newCanvasJPanel))
    None)
  (defn autoMirror [self]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (setv canvasJPanel (self.getCurrentFrame))
    (setv newCanvasJPanel (canvasJPanel.duplicate))
    (newCanvasJPanel.mirror)
    (self.initDuplicate newCanvasJPanel)
    None)
  (defn select_j1_1 [self #^ int index]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (with [(java_monitor self.lockObject)]
      (when (< index (self.canvasJPanelList.size))
        (setv canvasJPanel (self.canvasJPanelList.get index))
        (when (is-not canvasJPanel None)
          (self.canvasHolderJPanel.removeAll)
          (self.canvasHolderJPanel.add canvasJPanel)
          (setv self.selectedFrame index)
          (canvasJPanel.changed)
          (self.canvasHolderJPanel.repaint)
          (canvasJPanel.repaint))))
    None)
  (defn select_j1_2 [self #^ MutableTreeNode treeNode]
    (import java.util.HashMap [HashMap])
    (setv canvasJPanelHashMap (self.getCanvasHashMap))
    (setv frameInteger (canvasJPanelHashMap.get treeNode))
    (when (is-not frameInteger None)
      ((if (= (. (type self) __name__) "WorkAreaJPanel") (getattr self "select_j1_1" self.select) self.select) (int frameInteger)))
    None)
  (defn [staticmethod] getDocument []
    (import org.w3c.dom.Document [Document])
    (return WorkAreaJPanel.document))
  (defn toDocument [self]
    (import org.allbinary.graphics.j2me.workarea.WorkAreaDom [WorkAreaDom])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaDom [WorkAreaDom])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaDom [WorkAreaDom])
    (import org.allbinary.dom.DomHelper [DomHelper])
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv WorkAreaJPanel.document (. (DomHelper.getInstance) (createDocument)))
    (setv workAreaNode (WorkAreaJPanel.document.createElement WorkAreaDom.WORKAREA))
    (setv nameNode (WorkAreaJPanel.document.createElement WorkAreaDom.NAME))
    (setv nameTextNode (WorkAreaJPanel.document.createTextNode self.name))
    (nameNode.appendChild nameTextNode)
    (setv framesNode (WorkAreaJPanel.document.createElement WorkAreaDom.FRAMES))
    (setv size (self.canvasJPanelList.size))
    (for [index (range 0 size)]
      (setv canvasJPanel (self.canvasJPanelList.get index))
      (framesNode.appendChild (canvasJPanel.toDom)))
    (workAreaNode.appendChild nameNode)
    (workAreaNode.appendChild framesNode)
    (WorkAreaJPanel.document.appendChild workAreaNode)
    (return WorkAreaJPanel.document))
  (defn initComponents [self]
    (setv self.innerJPanel (JPanel))
    (self.setLayout (GridLayout 1 1))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73642 [KeyAdapter]
      (defn keyTyped [self #^ KeyEvent evt]
        (. (if (hasattr self "innerJPanelKeyTyped") self _java_listener_owner) (innerJPanelKeyTyped evt))
        None)
      (defn keyPressed [self #^ KeyEvent evt]
        (. (if (hasattr self "innerJPanelKeyPressed") self _java_listener_owner) (innerJPanelKeyPressed evt))
        None)
      (defn keyReleased [self #^ KeyEvent evt]
        (. (if (hasattr self "innerJPanelKeyReleased") self _java_listener_owner) (innerJPanelKeyReleased evt))
        None))
    (self.innerJPanel.addKeyListener (_JavaListenerN73642))
    (self.add self.innerJPanel)
    None)
  (defn innerJPanelKeyReleased [self #^ KeyEvent evt]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (. (StatusFactory.getInstance) (setStatus "Key Pressed1"))
    None)
  (defn innerJPanelKeyPressed [self #^ KeyEvent evt]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (. (StatusFactory.getInstance) (setStatus "Key Pressed2"))
    None)
  (defn innerJPanelKeyTyped [self #^ KeyEvent evt]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (. (StatusFactory.getInstance) (setStatus "Key Pressed3"))
    None)
  (defn keyPressed [self #^ KeyEvent keyEvent]
    (. (self.getCurrentFrame) (keyPressed keyEvent))
    None)
  (defn keyReleased [self #^ KeyEvent keyEvent]
    None)
  (defn keyTyped [self #^ KeyEvent keyEvent]
    None)
  (defn delete [self #^ MyCanvasEvent evt]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (setv canvasJPanelHashMap (self.getCanvasHashMap))
    (when (canvasJPanelHashMap.containsKey (evt.getTreeNode))
      (self.canvasHolderJPanel.removeAll)
      (setv frameInt (canvasJPanelHashMap.get (evt.getTreeNode)))
      (self.canvasJPanelList.remove (int frameInt))
      ((if (= (. (type self) __name__) "WorkAreaJPanel") (getattr self "select_j1_1" self.select) self.select) (int frameInt)))
    None)
  (defn duplicate_j1_2 [self #^ MyCanvasEvent evt]
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    ((if (= (. (type self) __name__) "WorkAreaJPanel") (getattr self "duplicate_j1_1" self.duplicate) self.duplicate) (evt.getTreeNode))
    None)
  (defn duplicate [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "MutableTreeNode")))))
      (return ((. (get __class__.__dict__ "duplicate_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "duplicate_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "duplicate_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (duplicate #* args))))
  (defn select_j1_3 [self #^ MyCanvasEvent evt]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    ((if (= (. (type self) __name__) "WorkAreaJPanel") (getattr self "select_j1_2" self.select) self.select) (evt.getTreeNode))
    (. (StatusFactory.getInstance) (setStatus "Frame Selected"))
    None)
  (defn select [self #* args]
    (when (and (= (len args) 1) True (isinstance (get args 0) int) (not (isinstance (get args 0) bool)))
      (return ((. (get __class__.__dict__ "select_j1_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "MutableTreeNode")))))
      (return ((. (get __class__.__dict__ "select_j1_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "select_j1_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "select_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (select #* args))))
  (defn rotate [self #^ MyCanvasEvent evt]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (setv canvasJPanelHashMap (self.getCanvasHashMap))
    (setv treeNode (evt.getTreeNode))
    (setv frameInt (canvasJPanelHashMap.get (evt.getTreeNode)))
    (setv canvasJPanel (self.canvasJPanelList.get (int frameInt)))
    (when (is-not canvasJPanel None)
      (canvasJPanel.addAngle (evt.getAngle))
      ((if (= (. (type self) __name__) "WorkAreaJPanel") (getattr self "select_j1_1" self.select) self.select) (int frameInt)))
    (. (StatusFactory.getInstance) (setStatus "Canvas Rotated"))
    None)
  (defn explode [self #^ MyCanvasEvent evt]
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (self.explodeAll)
    None)
  (defn autoExplode_j1 [self #^ MyCanvasEvent evt]
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (self.autoExplode 10 0)
    None)
  (defn autoExplode [self #* args]
    (setv implementation (__class__.__dict__.get (+ "autoExplode_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (autoExplode #* args))))
  (defn center_j0 [self]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel [CanvasJPanel])
    (setv canvasJPanel (self.getCurrentFrame))
    (canvasJPanel.center)
    None)
  (defn center_j1 [self #^ MyCanvasEvent evt]
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (self.center)
    None)
  (defn center [self #* args]
    (setv implementation (__class__.__dict__.get (+ "center_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (center #* args))))
  (defn run [self]
    (try
      (while True
        (if (java_predicate self "isPlaying")
          (do
            (setv size (self.canvasJPanelList.size))
            (for [index (range 0 size)]
              (when (not (java_predicate self "isPlaying"))
                (break))
              ((if (= (. (type self) __name__) "WorkAreaJPanel") (getattr self "select_j1_1" self.select) self.select) index)
              (time.sleep (/ 100 1000))))
          (time.sleep (/ 500 1000)))
        (time.sleep (/ 250 1000)))
      (except [e Exception]
        None))
    None))

; from java.awt.Component import Component
; from java.awt.Dimension import Dimension
; from java.awt.GridBagLayout import GridBagLayout
; from java.util.HashMap import HashMap
; from java.util.LinkedList import LinkedList
; from javax.swing import *
; from javax.swing.tree.MutableTreeNode import MutableTreeNode
; from org.allbinary.dom.DomHelper import DomHelper
; from org.allbinary.graphics.j2me.StatusFactory import StatusFactory
; from org.allbinary.graphics.j2me.workarea.canvas.CanvasDom import CanvasDom
; from org.allbinary.graphics.j2me.workarea.canvas.CanvasJPanel import CanvasJPanel
; from org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent import MyCanvasEvent
; from org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService import MyCanvasEventService
; from org.allbinary.graphics.j2me.workarea.properties.PropertiesJPanel import PropertiesJPanel
; from org.allbinary.graphics.j2me.workarea.tools.ToolJPanel import ToolJPanel
; from org.allbinary.log.LOGGING import LOGGING
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node
; from java.awt.GridBagConstraints import GridBagConstraints
; from java.awt.GridLayout import GridLayout
; from java.awt.event.KeyAdapter import KeyAdapter
; from java.awt.event.KeyEvent import KeyEvent

