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
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] WorkAreaJTreeJPanel [JPanel]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "rootTreeNode" None))
    (. (vars self) (setdefault "workAreaJTree" None))
    (. (vars self) (setdefault "highlightedBasicArrayList" None))
    (. (vars self) (setdefault "copyJMenuItem" None))
    (. (vars self) (setdefault "deleteJMenuItem" None))
    (. (vars self) (setdefault "itemJPopupMenu" None))
    (. (vars self) (setdefault "itemJScrollPane1" None))
    (. (vars self) (setdefault "rotateJMenuItem" None))
    (. (vars self) (setdefault "workAreaPropertiesJPanel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "rootTreeNode" (vars self))
      (setv self.rootTreeNode None))
    (when (not-in "workAreaJTree" (vars self))
      (setv self.workAreaJTree None))
    (when (not-in "highlightedBasicArrayList" (vars self))
      (setv self.highlightedBasicArrayList None))
    (when (not-in "copyJMenuItem" (vars self))
      (setv self.copyJMenuItem None))
    (when (not-in "deleteJMenuItem" (vars self))
      (setv self.deleteJMenuItem None))
    (when (not-in "itemJPopupMenu" (vars self))
      (setv self.itemJPopupMenu None))
    (when (not-in "itemJScrollPane1" (vars self))
      (setv self.itemJScrollPane1 None))
    (when (not-in "rotateJMenuItem" (vars self))
      (setv self.rotateJMenuItem None))
    (when (not-in "workAreaPropertiesJPanel" (vars self))
      (setv self.workAreaPropertiesJPanel None))
    None)
  (defn __init__ [self #^ str workAreaName]
    (__class__._java_defaults self)
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (setv self.rootTreeNode (DefaultMutableTreeNode workAreaName))
    (self.workAreaPropertiesJPanel.removeAll)
    (self.updateTree)
    (setv self.highlightedBasicArrayList (BasicArrayListD))
    None)
  (defn add [self #^ MutableTreeNode treeNode]
    (self.rootTreeNode.add treeNode)
    None)
  (defn updateTree [self]
    (setv self.workAreaJTree (JTree self.rootTreeNode))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN66826 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "workAreaJTreeMousePressed") self _java_listener_owner) (workAreaJTreeMousePressed evt))
        None))
    (self.workAreaJTree.addMouseListener (_JavaListenerN66826))
    (self.workAreaPropertiesJPanel.removeAll)
    (self.workAreaPropertiesJPanel.add self.workAreaJTree)
    None)
  (defn getNode_j1_1 [self #^ (get list TreePath) treePathArray]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv basicArrayList (BasicArrayListD))
    (when (is-not treePathArray None)
      (for [index (range 0 (len treePathArray))]
        (basicArrayList.add ((if (= (. (type self) __name__) "WorkAreaJTreeJPanel") (getattr self "getNode_j1_2" self.getNode) self.getNode) (get treePathArray index)))))
    (return basicArrayList))
  (defn getNode_j1_2 [self #^ TreePath treePath]
    (when (is-not treePath None)
      (setv obj (treePath.getPath))
      (when (is-not obj None)
        (setv node (get obj (- (len obj) 1)))
        (return node)))
    (return None))
  (defn getNode [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) list)))
      (return ((. (get __class__.__dict__ "getNode_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "getNode_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getNode_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getNode #* args))))
  (defn deselectAll [self]
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService [MyGraphicItemEventService])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource [MyGraphicItemEventSource])
    (setv size (self.highlightedBasicArrayList.size))
    (self.logUtil.putF (+ "size: " (str size)) self "deselectAll")
    (for [index (range 0 size)]
      (setv node (self.highlightedBasicArrayList.get index))
      (MyGraphicItemEventService.fire (MyGraphicItemEvent (MyGraphicItemEventSource MyGraphicItemEventService.DESELECT node))))
    (self.highlightedBasicArrayList.clear)
    None)
  (defn selectGraphicItem [self #^ DefaultMutableTreeNode node]
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService [MyGraphicItemEventService])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource [MyGraphicItemEventSource])
    (self.highlightedBasicArrayList.add node)
    (MyGraphicItemEventService.fire (MyGraphicItemEvent (MyGraphicItemEventSource MyGraphicItemEventService.SELECT node)))
    None)
  (defn removeGraphicItem [self #^ DefaultMutableTreeNode node]
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService [MyGraphicItemEventService])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource [MyGraphicItemEventSource])
    (MyGraphicItemEventService.fire (MyGraphicItemEvent (MyGraphicItemEventSource MyGraphicItemEventService.DELETE node)))
    None)
  (defn removeCanvas [self #^ DefaultMutableTreeNode node]
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService [MyCanvasEventService])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource [MyCanvasEventSource])
    (MyCanvasEventService.fire (MyCanvasEvent (MyCanvasEventSource MyCanvasEventService.DELETE node)))
    None)
  (defn remove [self #^ TreePath treePath]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel [CanvasTreeLabel])
    (setv node ((if (= (. (type self) __name__) "WorkAreaJTreeJPanel") (getattr self "getNode_j1_2" self.getNode) self.getNode) treePath))
    (when (is-not node None)
      (if (isinstance (node.getUserObject) CanvasTreeLabel)
        (self.removeCanvas node)
        (self.removeGraphicItem node)))
    (setv parent (node.getParent))
    (parent.remove node)
    None)
  (defn copy_j0 [self]
    (setv treePath (self.workAreaJTree.getSelectionPath))
    (self.copy treePath)
    (self.updateTree)
    (self.expand)
    (self.repaint)
    None)
  (defn copy_j1 [self #^ TreePath treePath]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel [CanvasTreeLabel])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService [MyCanvasEventService])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource [MyCanvasEventSource])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService [MyGraphicItemEventService])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource [MyGraphicItemEventSource])
    (setv node ((if (= (. (type self) __name__) "WorkAreaJTreeJPanel") (getattr self "getNode_j1_2" self.getNode) self.getNode) treePath))
    (when (is-not node None)
      (if (isinstance (node.getUserObject) CanvasTreeLabel)
        (MyCanvasEventService.fire (MyCanvasEvent (MyCanvasEventSource MyCanvasEventService.DUPLICATE node)))
        (MyGraphicItemEventService.fire (MyGraphicItemEvent (MyGraphicItemEventSource MyGraphicItemEventService.DUPLICATE node)))))
    None)
  (defn copy [self #* args]
    (setv implementation (__class__.__dict__.get (+ "copy_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (copy #* args))))
  (defn rotate [self #^ TreePath treePath #^ float angle]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel [CanvasTreeLabel])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService [MyCanvasEventService])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource [MyCanvasEventSource])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService [MyGraphicItemEventService])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource [MyGraphicItemEventSource])
    (setv node ((if (= (. (type self) __name__) "WorkAreaJTreeJPanel") (getattr self "getNode_j1_2" self.getNode) self.getNode) treePath))
    (when (is-not node None)
      (if (isinstance (node.getUserObject) CanvasTreeLabel)
        (MyCanvasEventService.fire (MyCanvasEvent (MyCanvasEventSource MyCanvasEventService.ROTATE angle node)))
        (MyGraphicItemEventService.fire (MyGraphicItemEvent (MyGraphicItemEventSource MyGraphicItemEventService.ROTATE angle node)))))
    None)
  (defn getRootTreeNode [self]
    (return self.rootTreeNode))
  (defn expand_j0 [self]
    (self.workAreaJTree.expandRow 0)
    (self.workAreaJTree.expandRow 1)
    None)
  (defn expand_j1 [self #^ TreePath treePath]
    (self.workAreaJTree.expandPath treePath)
    None)
  (defn expand [self #* args]
    (setv implementation (__class__.__dict__.get (+ "expand_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (expand #* args))))
  (defn initComponents [self]
    (setv self.itemJPopupMenu (JPopupMenu))
    (setv self.deleteJMenuItem (JMenuItem))
    (setv self.copyJMenuItem (JMenuItem))
    (setv self.rotateJMenuItem (JMenuItem))
    (setv self.itemJScrollPane1 (JScrollPane))
    (setv self.workAreaPropertiesJPanel (JPanel))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69996 [PopupMenuListener]
      (defn popupMenuCanceled [self #^ PopupMenuEvent evt]
        None)
      (defn popupMenuWillBecomeInvisible [self #^ PopupMenuEvent evt]
        (. (if (hasattr self "itemJPopupMenuPopupMenuWillBecomeInvisible") self _java_listener_owner) (itemJPopupMenuPopupMenuWillBecomeInvisible evt))
        None)
      (defn popupMenuWillBecomeVisible [self #^ PopupMenuEvent evt]
        (. (if (hasattr self "itemJPopupMenuPopupMenuWillBecomeVisible") self _java_listener_owner) (itemJPopupMenuPopupMenuWillBecomeVisible evt))
        None))
    (self.itemJPopupMenu.addPopupMenuListener (_JavaListenerN69996))
    (self.deleteJMenuItem.setText "Delete")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70244 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "deleteJMenuItemMousePressed") self _java_listener_owner) (deleteJMenuItemMousePressed evt))
        None))
    (self.deleteJMenuItem.addMouseListener (_JavaListenerN70244))
    (self.itemJPopupMenu.add self.deleteJMenuItem)
    (self.copyJMenuItem.setText "Copy")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70420 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "copyJMenuItemMousePressed") self _java_listener_owner) (copyJMenuItemMousePressed evt))
        None))
    (self.copyJMenuItem.addMouseListener (_JavaListenerN70420))
    (self.itemJPopupMenu.add self.copyJMenuItem)
    (self.rotateJMenuItem.setText "Rotate 45*")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70596 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "rotateJMenuItemMousePressed") self _java_listener_owner) (rotateJMenuItemMousePressed evt))
        None))
    (self.rotateJMenuItem.addMouseListener (_JavaListenerN70596))
    (self.itemJPopupMenu.add self.rotateJMenuItem)
    (self.setLayout (GridLayout 1 1))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70780 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "workAreaPropertiesJPanelMousePressed") self _java_listener_owner) (workAreaPropertiesJPanelMousePressed evt))
        None))
    (self.workAreaPropertiesJPanel.addMouseListener (_JavaListenerN70780))
    (self.workAreaPropertiesJPanel.setLayout (GridLayout 1 0))
    (self.itemJScrollPane1.setViewportView self.workAreaPropertiesJPanel)
    (self.add self.itemJScrollPane1)
    None)
  (defn rotateJMenuItemMousePressed [self #^ MouseEvent evt]
    (try
      (setv treePath (self.workAreaJTree.getSelectionPath))
      (self.rotate treePath 45.0)
      (self.updateTree)
      (self.expand)
      (self.repaint)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "rotateJMenuItemMousePressed" e)))
    None)
  (defn workAreaJTreeMousePressed [self #^ MouseEvent evt]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel [CanvasTreeLabel])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService [MyCanvasEventService])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource [MyCanvasEventSource])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv selectedTreePathArray (self.workAreaJTree.getSelectionPaths))
      (setv list_ ((if (= (. (type self) __name__) "WorkAreaJTreeJPanel") (getattr self "getNode_j1_1" self.getNode) self.getNode) selectedTreePathArray))
      (when (> (list_.size) 0)
        (when (= (& (evt.getModifiers) evt.BUTTON3_MASK) evt.BUTTON3_MASK)
          (for [index (range 0 (len selectedTreePathArray))]
            (setv defaultMutableTreeNode (list_.get index))
            (if (isinstance (defaultMutableTreeNode.getUserObject) CanvasTreeLabel)
              (self.itemJPopupMenu.show self (evt.getX) (evt.getY))
              (self.itemJPopupMenu.show self (evt.getX) (evt.getY)))))
        (when (= (& (evt.getModifiers) evt.BUTTON1_MASK) evt.BUTTON1_MASK)
          (self.deselectAll)
          (for [index (range 0 (len selectedTreePathArray))]
            (setv defaultMutableTreeNode (list_.get index))
            (if (isinstance (defaultMutableTreeNode.getUserObject) CanvasTreeLabel)
              (MyCanvasEventService.fire (MyCanvasEvent (MyCanvasEventSource MyCanvasEventService.SELECT defaultMutableTreeNode)))
              (self.selectGraphicItem defaultMutableTreeNode)))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "workAreaJTreeMousePressed" e)))
    None)
  (defn itemJPopupMenuPopupMenuWillBecomeInvisible [self #^ PopupMenuEvent evt]
    None)
  (defn itemJPopupMenuPopupMenuWillBecomeVisible [self #^ PopupMenuEvent evt]
    None)
  (defn copyJMenuItemMousePressed [self #^ MouseEvent evt]
    (try
      (self.copy)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "copyJMenuItemMousePressed" e)))
    None)
  (defn deleteJMenuItemMousePressed [self #^ MouseEvent evt]
    (try
      (setv selectedTreePathArray (self.workAreaJTree.getSelectionPaths))
      (for [index (range 0 (len selectedTreePathArray))]
        (setv treePath (get selectedTreePathArray index))
        (self.remove treePath)
        (self.updateTree)
        (self.expand)
        (self.repaint))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "deleteJMenuItemMousePressed" e)))
    None)
  (defn workAreaPropertiesJPanelMousePressed [self #^ MouseEvent evt]
    None))

; from javax.swing.JTree import JTree
; from javax.swing.tree.DefaultMutableTreeNode import DefaultMutableTreeNode
; from javax.swing.tree.MutableTreeNode import MutableTreeNode
; from javax.swing.tree.TreePath import TreePath
; from org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel import CanvasTreeLabel
; from org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent import MyCanvasEvent
; from org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService import MyCanvasEventService
; from org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource import MyCanvasEventSource
; from org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent import MyGraphicItemEvent
; from org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService import MyGraphicItemEventService
; from org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource import MyGraphicItemEventSource
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from java.awt.GridLayout import GridLayout
; from java.awt.event.MouseAdapter import MouseAdapter
; from java.awt.event.MouseEvent import MouseEvent
; from javax.swing.JMenuItem import JMenuItem
; from javax.swing.JPopupMenu import JPopupMenu
; from javax.swing.JScrollPane import JScrollPane
; from javax.swing.event.PopupMenuEvent import PopupMenuEvent
; from javax.swing.event.PopupMenuListener import PopupMenuListener

