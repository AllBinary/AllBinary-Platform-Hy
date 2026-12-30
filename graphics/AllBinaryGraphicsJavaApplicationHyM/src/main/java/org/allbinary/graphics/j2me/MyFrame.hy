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
; package org.allbinary.graphics.j2me
(import __future__ [annotations])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import sys)
(import threading)
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.gui.dialog.FileJDialogListenerInterface [FileJDialogListenerInterface])
(import org.allbinary.gui.dialog.HashMapJDialogListenerInterface [HashMapJDialogListenerInterface])
; from java.awt.event.KeyListener import KeyListener
; from javax.swing.JFrame import JFrame
(defclass [java_inherited_overloads] MyFrame [#* (java_bases JFrame FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener)]
  (setv #^ int MAXWORKAREAS 10)
  (setv #^ int numberOfWorkAreas 0)
  (setv #^ str PATH "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication")
  (setv #^ str SAVE_PATH None)
  (setv #^ str TEMPLATE_EXPORT_PATH None)
  (setv #^ JLabel statusJLabel None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "guiLog" None))
    (. (vars self) (setdefault "xslHelper" None))
    (. (vars self) (setdefault "JAVA_TEMPLATE" None))
    (. (vars self) (setdefault "SAVEEXTENSION" None))
    (. (vars self) (setdefault "JAVAEXTENSION" None))
    (. (vars self) (setdefault "fileJDialog" None))
    (. (vars self) (setdefault "rotateJDialog" None))
    (. (vars self) (setdefault "animateJButton" None))
    (. (vars self) (setdefault "autoDamageJMenuItem" None))
    (. (vars self) (setdefault "autoExplodeJMenuItem" None))
    (. (vars self) (setdefault "autoGrowJMenuItem" None))
    (. (vars self) (setdefault "autoRotateGenerationJMenuItem" None))
    (. (vars self) (setdefault "autoSheildMenuItem" None))
    (. (vars self) (setdefault "autoShrinkJMenuItem" None))
    (. (vars self) (setdefault "centerJMenuItem" None))
    (. (vars self) (setdefault "copyJMenuItem1" None))
    (. (vars self) (setdefault "exitJMenuItem" None))
    (. (vars self) (setdefault "explodeAllJMenuItem" None))
    (. (vars self) (setdefault "exportJMenuItem1" None))
    (. (vars self) (setdefault "fileJMenu" None))
    (. (vars self) (setdefault "frameJMenu" None))
    (. (vars self) (setdefault "generateJMenu" None))
    (. (vars self) (setdefault "insertAfterJMenuItem" None))
    (. (vars self) (setdefault "insertBeforeJMenuItem" None))
    (. (vars self) (setdefault "jButton1" None))
    (. (vars self) (setdefault "jButton2" None))
    (. (vars self) (setdefault "jButton3" None))
    (. (vars self) (setdefault "jButton4" None))
    (. (vars self) (setdefault "jButton41" None))
    (. (vars self) (setdefault "jButton5" None))
    (. (vars self) (setdefault "jMenu1" None))
    (. (vars self) (setdefault "jMenuItem1" None))
    (. (vars self) (setdefault "jPanel1" None))
    (. (vars self) (setdefault "jTabbedPane" None))
    (. (vars self) (setdefault "jToolBar1" None))
    (. (vars self) (setdefault "mainJPanel" None))
    (. (vars self) (setdefault "menuJMenuBar" None))
    (. (vars self) (setdefault "newJMenuItem" None))
    (. (vars self) (setdefault "nextFrameJMenuItem" None))
    (. (vars self) (setdefault "objectJMenu" None))
    (. (vars self) (setdefault "openJButton" None))
    (. (vars self) (setdefault "openJMenuItem" None))
    (. (vars self) (setdefault "playJButton" None))
    (. (vars self) (setdefault "previousFrameJMenuItem" None))
    (. (vars self) (setdefault "removeJMenuItem" None))
    (. (vars self) (setdefault "saveAsJMenuItem" None))
    (. (vars self) (setdefault "saveJButton" None))
    (. (vars self) (setdefault "saveJMenuItem" None))
    (. (vars self) (setdefault "statusJPanel" None))
    (. (vars self) (setdefault "stopJjButton" None))
    (. (vars self) (setdefault "viewJMenu" None))
    (. (vars self) (setdefault "zoomInJMenuItem" None))
    (. (vars self) (setdefault "zoomOutJMenuItem" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.data.tree.dom.XslHelper [XslHelper])
    (import org.allbinary.logic.communication.log.GuiLog [GuiLog])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.guiLog (GuiLog.getInstance))
    (setv self.xslHelper (XslHelper.getInstance))
    (setv self.JAVA_TEMPLATE "svgExport.xsl")
    (setv self.SAVEEXTENSION ".gxml")
    (setv self.JAVAEXTENSION ".javax")
    (when (not-in "fileJDialog" (vars self))
      (setv self.fileJDialog None))
    (when (not-in "rotateJDialog" (vars self))
      (setv self.rotateJDialog None))
    (when (not-in "animateJButton" (vars self))
      (setv self.animateJButton None))
    (when (not-in "autoDamageJMenuItem" (vars self))
      (setv self.autoDamageJMenuItem None))
    (when (not-in "autoExplodeJMenuItem" (vars self))
      (setv self.autoExplodeJMenuItem None))
    (when (not-in "autoGrowJMenuItem" (vars self))
      (setv self.autoGrowJMenuItem None))
    (when (not-in "autoRotateGenerationJMenuItem" (vars self))
      (setv self.autoRotateGenerationJMenuItem None))
    (when (not-in "autoSheildMenuItem" (vars self))
      (setv self.autoSheildMenuItem None))
    (when (not-in "autoShrinkJMenuItem" (vars self))
      (setv self.autoShrinkJMenuItem None))
    (when (not-in "centerJMenuItem" (vars self))
      (setv self.centerJMenuItem None))
    (when (not-in "copyJMenuItem1" (vars self))
      (setv self.copyJMenuItem1 None))
    (when (not-in "exitJMenuItem" (vars self))
      (setv self.exitJMenuItem None))
    (when (not-in "explodeAllJMenuItem" (vars self))
      (setv self.explodeAllJMenuItem None))
    (when (not-in "exportJMenuItem1" (vars self))
      (setv self.exportJMenuItem1 None))
    (when (not-in "fileJMenu" (vars self))
      (setv self.fileJMenu None))
    (when (not-in "frameJMenu" (vars self))
      (setv self.frameJMenu None))
    (when (not-in "generateJMenu" (vars self))
      (setv self.generateJMenu None))
    (when (not-in "insertAfterJMenuItem" (vars self))
      (setv self.insertAfterJMenuItem None))
    (when (not-in "insertBeforeJMenuItem" (vars self))
      (setv self.insertBeforeJMenuItem None))
    (when (not-in "jButton1" (vars self))
      (setv self.jButton1 None))
    (when (not-in "jButton2" (vars self))
      (setv self.jButton2 None))
    (when (not-in "jButton3" (vars self))
      (setv self.jButton3 None))
    (when (not-in "jButton4" (vars self))
      (setv self.jButton4 None))
    (when (not-in "jButton41" (vars self))
      (setv self.jButton41 None))
    (when (not-in "jButton5" (vars self))
      (setv self.jButton5 None))
    (when (not-in "jMenu1" (vars self))
      (setv self.jMenu1 None))
    (when (not-in "jMenuItem1" (vars self))
      (setv self.jMenuItem1 None))
    (when (not-in "jPanel1" (vars self))
      (setv self.jPanel1 None))
    (when (not-in "jTabbedPane" (vars self))
      (setv self.jTabbedPane None))
    (when (not-in "jToolBar1" (vars self))
      (setv self.jToolBar1 None))
    (when (not-in "mainJPanel" (vars self))
      (setv self.mainJPanel None))
    (when (not-in "menuJMenuBar" (vars self))
      (setv self.menuJMenuBar None))
    (when (not-in "newJMenuItem" (vars self))
      (setv self.newJMenuItem None))
    (when (not-in "nextFrameJMenuItem" (vars self))
      (setv self.nextFrameJMenuItem None))
    (when (not-in "objectJMenu" (vars self))
      (setv self.objectJMenu None))
    (when (not-in "openJButton" (vars self))
      (setv self.openJButton None))
    (when (not-in "openJMenuItem" (vars self))
      (setv self.openJMenuItem None))
    (when (not-in "playJButton" (vars self))
      (setv self.playJButton None))
    (when (not-in "previousFrameJMenuItem" (vars self))
      (setv self.previousFrameJMenuItem None))
    (when (not-in "removeJMenuItem" (vars self))
      (setv self.removeJMenuItem None))
    (when (not-in "saveAsJMenuItem" (vars self))
      (setv self.saveAsJMenuItem None))
    (when (not-in "saveJButton" (vars self))
      (setv self.saveJButton None))
    (when (not-in "saveJMenuItem" (vars self))
      (setv self.saveJMenuItem None))
    (when (not-in "statusJPanel" (vars self))
      (setv self.statusJPanel None))
    (when (not-in "stopJjButton" (vars self))
      (setv self.stopJjButton None))
    (when (not-in "viewJMenu" (vars self))
      (setv self.viewJMenu None))
    (when (not-in "zoomInJMenuItem" (vars self))
      (setv self.zoomInJMenuItem None))
    (when (not-in "zoomOutJMenuItem" (vars self))
      (setv self.zoomOutJMenuItem None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.j2me.dialog.RotateJDialog [RotateJDialog])
    (import org.allbinary.gui.dialog.FileJDialog [FileJDialog])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (self.setSize (Dimension 550 400))
    (self.mainJPanel.setSize (Dimension 550 400))
    (self.jTabbedPane.setSize (Dimension 550 400))
    (setv self.fileJDialog (FileJDialog))
    (self.fileJDialog.addFinishedListener self)
    (setv self.rotateJDialog (RotateJDialog self False))
    None)
  (defn initComponents [self]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv self.jToolBar1 (JToolBar))
    (setv self.jButton2 (JButton))
    (setv self.saveJButton (JButton))
    (setv self.jButton1 (JButton))
    (setv self.openJButton (JButton))
    (setv self.jButton3 (JButton))
    (setv self.jButton4 (JButton))
    (setv self.jButton41 (JButton))
    (setv self.jButton5 (JButton))
    (setv self.animateJButton (JButton))
    (setv self.playJButton (JButton))
    (setv self.stopJjButton (JButton))
    (setv self.jPanel1 (JPanel))
    (setv self.mainJPanel (JPanel))
    (setv self.jTabbedPane (JTabbedPane))
    (setv self.statusJPanel (JPanel))
    (setv MyFrame.statusJLabel (JLabel))
    (setv self.menuJMenuBar (JMenuBar))
    (setv self.fileJMenu (JMenu))
    (setv self.newJMenuItem (JMenuItem))
    (setv self.openJMenuItem (JMenuItem))
    (setv self.saveJMenuItem (JMenuItem))
    (setv self.saveAsJMenuItem (JMenuItem))
    (setv self.exportJMenuItem1 (JMenuItem))
    (setv self.exitJMenuItem (JMenuItem))
    (setv self.viewJMenu (JMenu))
    (setv self.zoomInJMenuItem (JMenuItem))
    (setv self.zoomOutJMenuItem (JMenuItem))
    (setv self.objectJMenu (JMenu))
    (setv self.explodeAllJMenuItem (JMenuItem))
    (setv self.frameJMenu (JMenu))
    (setv self.previousFrameJMenuItem (JMenuItem))
    (setv self.nextFrameJMenuItem (JMenuItem))
    (setv self.removeJMenuItem (JMenuItem))
    (setv self.copyJMenuItem1 (JMenuItem))
    (setv self.insertAfterJMenuItem (JMenuItem))
    (setv self.insertBeforeJMenuItem (JMenuItem))
    (setv self.generateJMenu (JMenu))
    (setv self.centerJMenuItem (JMenuItem))
    (setv self.autoDamageJMenuItem (JMenuItem))
    (setv self.autoExplodeJMenuItem (JMenuItem))
    (setv self.autoGrowJMenuItem (JMenuItem))
    (setv self.jMenuItem1 (JMenuItem))
    (setv self.autoRotateGenerationJMenuItem (JMenuItem))
    (setv self.autoSheildMenuItem (JMenuItem))
    (setv self.autoShrinkJMenuItem (JMenuItem))
    (setv self.jMenu1 (JMenu))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69289 [WindowAdapter]
      (defn windowClosing [self #^ WindowEvent evt]
        (. (if (hasattr self "exitForm") self _java_listener_owner) (exitForm evt))
        None))
    (self.addWindowListener (_JavaListenerN69289))
    (self.jButton2.setText "New")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69428 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "jButton2ActionPerformed") self _java_listener_owner) (jButton2ActionPerformed evt))
        None))
    (self.jButton2.addActionListener (_JavaListenerN69428))
    (self.jToolBar1.add self.jButton2)
    (self.saveJButton.setText "Save")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69604 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "saveJButtonActionPerformed") self _java_listener_owner) (saveJButtonActionPerformed evt))
        None))
    (self.saveJButton.addActionListener (_JavaListenerN69604))
    (self.jToolBar1.add self.saveJButton)
    (self.jButton1.setText "Export")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69780 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "jButton1ActionPerformed") self _java_listener_owner) (jButton1ActionPerformed evt))
        None))
    (self.jButton1.addActionListener (_JavaListenerN69780))
    (self.jToolBar1.add self.jButton1)
    (self.openJButton.setText "Open")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69956 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "openJButtonActionPerformed") self _java_listener_owner) (openJButtonActionPerformed evt))
        None))
    (self.openJButton.addActionListener (_JavaListenerN69956))
    (self.jToolBar1.add self.openJButton)
    (self.jButton3.setText "Copy")
    (self.jToolBar1.add self.jButton3)
    (self.jButton4.setText "Insert Before")
    (self.jToolBar1.add self.jButton4)
    (self.jButton41.setText "Insert After")
    (self.jToolBar1.add self.jButton41)
    (self.jButton5.setText "Delete")
    (self.jToolBar1.add self.jButton5)
    (self.animateJButton.setText "AnimateEdit")
    (self.jToolBar1.add self.animateJButton)
    (self.playJButton.setText "Play")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70467 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "playJButtonMousePressed") self _java_listener_owner) (playJButtonMousePressed evt))
        None))
    (self.playJButton.addMouseListener (_JavaListenerN70467))
    (self.jToolBar1.add self.playJButton)
    (self.stopJjButton.setText "Stop")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70643 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "stopJjButtonMousePressed") self _java_listener_owner) (stopJjButtonMousePressed evt))
        None))
    (self.stopJjButton.addMouseListener (_JavaListenerN70643))
    (self.jToolBar1.add self.stopJjButton)
    (. (self.getContentPane) (add self.jToolBar1 BorderLayout.NORTH))
    (self.jPanel1.setLayout (GridLayout 1 0))
    (self.mainJPanel.setLayout (GridLayout 1 0))
    (self.jTabbedPane.setMinimumSize (Dimension 550 400))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70986 [ChangeListener]
      (defn stateChanged [self #^ ChangeEvent evt]
        (. (if (hasattr self "jTabbedPaneStateChanged") self _java_listener_owner) (jTabbedPaneStateChanged evt))
        None))
    (self.jTabbedPane.addChangeListener (_JavaListenerN70986))
    (self.mainJPanel.add self.jTabbedPane)
    (self.jPanel1.add self.mainJPanel)
    (. (self.getContentPane) (add self.jPanel1 BorderLayout.CENTER))
    (self.statusJPanel.setLayout (GridLayout 1 0))
    (MyFrame.statusJLabel.setText "Status Bar")
    (self.statusJPanel.add MyFrame.statusJLabel)
    (. (self.getContentPane) (add self.statusJPanel BorderLayout.SOUTH))
    (self.fileJMenu.setText "File")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71425 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "fileJMenuActionPerformed") self _java_listener_owner) (fileJMenuActionPerformed evt))
        None))
    (self.fileJMenu.addActionListener (_JavaListenerN71425))
    (self.newJMenuItem.setText "New")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71564 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "newJMenuItemActionPerformed") self _java_listener_owner) (newJMenuItemActionPerformed evt))
        None))
    (self.newJMenuItem.addActionListener (_JavaListenerN71564))
    (self.fileJMenu.add self.newJMenuItem)
    (self.openJMenuItem.setText "Open")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71740 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "openJMenuItemActionPerformed") self _java_listener_owner) (openJMenuItemActionPerformed evt))
        None))
    (self.openJMenuItem.addActionListener (_JavaListenerN71740))
    (self.fileJMenu.add self.openJMenuItem)
    (self.saveJMenuItem.setText "Save")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71916 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "saveJMenuItemMousePressed") self _java_listener_owner) (saveJMenuItemMousePressed evt))
        None))
    (self.saveJMenuItem.addMouseListener (_JavaListenerN71916))
    (self.fileJMenu.add self.saveJMenuItem)
    (self.saveAsJMenuItem.setText "SaveAs")
    (self.fileJMenu.add self.saveAsJMenuItem)
    (self.exportJMenuItem1.setText "Export")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72159 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "exportJMenuItem1ActionPerformed") self _java_listener_owner) (exportJMenuItem1ActionPerformed evt))
        None))
    (self.exportJMenuItem1.addActionListener (_JavaListenerN72159))
    (self.fileJMenu.add self.exportJMenuItem1)
    (self.exitJMenuItem.setText "Exit")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72335 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "exitJMenuItemActionPerformed") self _java_listener_owner) (exitJMenuItemActionPerformed evt))
        None))
    (self.exitJMenuItem.addActionListener (_JavaListenerN72335))
    (self.fileJMenu.add self.exitJMenuItem)
    (self.menuJMenuBar.add self.fileJMenu)
    (self.viewJMenu.setText "View")
    (self.zoomInJMenuItem.setText "Zoom In")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72578 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "zoomInJMenuItemMousePressed") self _java_listener_owner) (zoomInJMenuItemMousePressed evt))
        None))
    (self.zoomInJMenuItem.addMouseListener (_JavaListenerN72578))
    (self.viewJMenu.add self.zoomInJMenuItem)
    (self.zoomOutJMenuItem.setText "Zoom Out")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72754 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "zoomOutJMenuItemMousePressed") self _java_listener_owner) (zoomOutJMenuItemMousePressed evt))
        None))
    (self.zoomOutJMenuItem.addMouseListener (_JavaListenerN72754))
    (self.viewJMenu.add self.zoomOutJMenuItem)
    (self.menuJMenuBar.add self.viewJMenu)
    (self.objectJMenu.setText "Objects")
    (self.explodeAllJMenuItem.setText "Explode All")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72997 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "explodeAllJMenuItemMousePressed") self _java_listener_owner) (explodeAllJMenuItemMousePressed evt))
        None))
    (self.explodeAllJMenuItem.addMouseListener (_JavaListenerN72997))
    (self.objectJMenu.add self.explodeAllJMenuItem)
    (self.menuJMenuBar.add self.objectJMenu)
    (self.frameJMenu.setText "Frame")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73210 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "frameJMenuActionPerformed") self _java_listener_owner) (frameJMenuActionPerformed evt))
        None))
    (self.frameJMenu.addActionListener (_JavaListenerN73210))
    (self.previousFrameJMenuItem.setText "Previous")
    (self.frameJMenu.add self.previousFrameJMenuItem)
    (self.nextFrameJMenuItem.setText (. (CommonLabels.getInstance) NEXT))
    (self.frameJMenu.add self.nextFrameJMenuItem)
    (self.removeJMenuItem.setText "Remove")
    (self.frameJMenu.add self.removeJMenuItem)
    (self.copyJMenuItem1.setText "Copy")
    (self.frameJMenu.add self.copyJMenuItem1)
    (self.insertAfterJMenuItem.setText "Ins After")
    (self.frameJMenu.add self.insertAfterJMenuItem)
    (self.insertBeforeJMenuItem.setText "Ins Before")
    (self.frameJMenu.add self.insertBeforeJMenuItem)
    (self.menuJMenuBar.add self.frameJMenu)
    (self.generateJMenu.setText "Generate")
    (self.centerJMenuItem.setText "Center")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73838 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "centerJMenuItemActionPerformed") self _java_listener_owner) (centerJMenuItemActionPerformed evt))
        None))
    (self.centerJMenuItem.addActionListener (_JavaListenerN73838))
    (self.generateJMenu.add self.centerJMenuItem)
    (self.autoDamageJMenuItem.setText "Damage")
    (self.generateJMenu.add self.autoDamageJMenuItem)
    (self.autoExplodeJMenuItem.setText "Explode")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN74081 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "autoExplodeJMenuItemMousePressed") self _java_listener_owner) (autoExplodeJMenuItemMousePressed evt))
        None))
    (self.autoExplodeJMenuItem.addMouseListener (_JavaListenerN74081))
    (self.generateJMenu.add self.autoExplodeJMenuItem)
    (self.autoGrowJMenuItem.setText "Grow")
    (self.generateJMenu.add self.autoGrowJMenuItem)
    (self.jMenuItem1.setText "Mirror")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN74324 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "jMenuItem1ActionPerformed") self _java_listener_owner) (jMenuItem1ActionPerformed evt))
        None))
    (self.jMenuItem1.addActionListener (_JavaListenerN74324))
    (self.generateJMenu.add self.jMenuItem1)
    (self.autoRotateGenerationJMenuItem.setText "Rotate")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN74500 [MouseAdapter]
      (defn mousePressed [self #^ MouseEvent evt]
        (. (if (hasattr self "autoRotateGenerationJMenuItemMousePressed") self _java_listener_owner) (autoRotateGenerationJMenuItemMousePressed evt))
        None))
    (self.autoRotateGenerationJMenuItem.addMouseListener (_JavaListenerN74500))
    (self.generateJMenu.add self.autoRotateGenerationJMenuItem)
    (self.autoSheildMenuItem.setText "Shield")
    (self.generateJMenu.add self.autoSheildMenuItem)
    (self.autoShrinkJMenuItem.setText "Shrink")
    (self.generateJMenu.add self.autoShrinkJMenuItem)
    (self.menuJMenuBar.add self.generateJMenu)
    (self.jMenu1.setText "Help")
    (self.menuJMenuBar.add self.jMenu1)
    (self.setJMenuBar self.menuJMenuBar)
    (self.pack)
    None)
  (defn explodeAllJMenuItemMousePressed [self #^ MouseEvent evt]
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService [MyCanvasEventService])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource [MyCanvasEventSource])
    (try
      (MyCanvasEventService.fire (MyCanvasEvent (MyCanvasEventSource MyCanvasEventService.EXPLODE None)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "explodeAllJMenuItemMousePressed" e)))
    None)
  (defn autoExplodeJMenuItemMousePressed [self #^ MouseEvent evt]
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService [MyCanvasEventService])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource [MyCanvasEventSource])
    (try
      (MyCanvasEventService.fire (MyCanvasEvent (MyCanvasEventSource MyCanvasEventService.AUTOEXPLODE None)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "autoExplodeJMenuItemMousePressed" e)))
    None)
  (defn stopJjButtonMousePressed [self #^ MouseEvent evt]
    (. (self.getSelectedWorkArea) (stop))
    None)
  (defn playJButtonMousePressed [self #^ MouseEvent evt]
    (. (self.getSelectedWorkArea) (play))
    None)
  (defn autoRotateGenerationJMenuItemMousePressed [self #^ MouseEvent evt]
    (self.rotateJDialog.setVisible True)
    None)
  (defn zoomOutJMenuItemMousePressed [self #^ MouseEvent evt]
    (. (self.getSelectedWorkArea) (changeZoom (- 1)))
    None)
  (defn zoomInJMenuItemMousePressed [self #^ MouseEvent evt]
    (. (self.getSelectedWorkArea) (changeZoom 1))
    None)
  (defn openJMenuItemActionPerformed [self #^ ActionEvent evt]
    (self.openGraphics)
    None)
  (defn exportJMenuItem1ActionPerformed [self #^ ActionEvent evt]
    (self.export)
    None)
  (defn saveJMenuItemMousePressed [self #^ MouseEvent evt]
    (self.save)
    None)
  (defn jTabbedPaneStateChanged [self #^ ChangeEvent evt]
    (self.updateSelectedWorkArea)
    None)
  (defn frameJMenuActionPerformed [self #^ ActionEvent evt]
    None)
  (defn exitJMenuItemActionPerformed [self #^ ActionEvent evt]
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (exit 0))
    None)
  (defn newJMenuItemActionPerformed [self #^ ActionEvent evt]
    (self.newGraphics)
    None)
  (defn fileJMenuActionPerformed [self #^ ActionEvent evt]
    None)
  (defn exitForm [self #^ WindowEvent evt]
    (. (__import__ "java.lang.System" :fromlist ["System"]) System (exit 0))
    None)
  (defn openJButtonActionPerformed [self #^ ActionEvent evt]
    (self.openGraphics)
    None)
  (defn jButton2ActionPerformed [self #^ ActionEvent evt]
    (self.newGraphics)
    None)
  (defn centerJMenuItemActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent [MyCanvasEvent])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService [MyCanvasEventService])
    (import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource [MyCanvasEventSource])
    (try
      (MyCanvasEventService.fire (MyCanvasEvent (MyCanvasEventSource MyCanvasEventService.CENTER None)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "centerJMenuItemActionPerformed" e)))
    None)
  (defn saveJButtonActionPerformed [self #^ ActionEvent evt]
    (self.save)
    None)
  (defn jButton1ActionPerformed [self #^ ActionEvent evt]
    (self.export)
    None)
  (defn jMenuItem1ActionPerformed [self #^ ActionEvent evt]
    (try
      (. (self.getSelectedWorkArea) (autoMirror))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "centerJMenuItemActionPerformed" e)))
    None)
  (defn onFiles [self #^ (get list File) files]
    (import java.io.File [File])
    (import org.allbinary.dom.DomHelper [DomHelper])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaDom [WorkAreaDom])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel [WorkAreaJPanel])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface [WorkAreaJPanelInterface])
    (import org.w3c.dom.Document [Document])
    (try
      (self.logUtil.putF (+ "Reading: " (java_str files)) self "onFiles")
      (for [index (range 0 (len files))]
        (setv document (. (DomHelper.getInstance) (createDocument (get files index))))
        (setv workAreaJPanel (WorkAreaJPanel (WorkAreaDom document) (self.getSize)))
        (workAreaJPanel.setLayout (GridLayout 1 1))
        (self.add workAreaJPanel))
      (self.fileJDialog.setVisible False)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onFiles" e)))
    None)
  (defn newGraphics [self]
    (import org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog [NewWorkAreaJDialog])
    (import org.allbinary.log.LOGGING [LOGGING])
    (try
      (setv newName (+ "graphic" (str MyFrame.numberOfWorkAreas)))
      (setv dim (self.getSize))
      (setv newDialog (NewWorkAreaJDialog self False dim newName))
      (except [e Exception]
        (when (LOGGING.contains LOGGING.MENUEVENT)
          ((if (= (. (type self.guiLog) __name__) "GuiLog") (getattr self.guiLog "put_j4_1" self.guiLog.put) self.guiLog.put) self.commonStrings.EXCEPTION self "newJMenuItemActionPerformed" e))))
    None)
  (defn openGraphics [self]
    (import org.allbinary.log.LOGGING [LOGGING])
    (try
      (self.logUtil.putF "Starting" self "openImageJMenuItemActionPerformed")
      (self.fileJDialog.setVisible True)
      (except [e Exception]
        (when (LOGGING.contains LOGGING.MENUEVENT)
          ((if (= (. (type self.guiLog) __name__) "GuiLog") (getattr self.guiLog "put_j4_1" self.guiLog.put) self.guiLog.put) self.commonStrings.EXCEPTION self "open" e))))
    None)
  (defn export [self]
    (import java.io.File [File])
    (import org.allbinary.dom.DomHelper [DomHelper])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface [WorkAreaJPanelInterface])
    (import org.allbinary.log.LOGGING [LOGGING])
    (import org.w3c.dom.Document [Document])
    (try
      (setv workAreaJPanel (self.jTabbedPane.getSelectedComponent))
      (setv file (File (+ (if (is-not MyFrame.SAVE_PATH None) MyFrame.SAVE_PATH "null") "/" (if (is-not (setx _js (workAreaJPanel.getName)) None) _js "null") (if (is-not self.JAVAEXTENSION None) self.JAVAEXTENSION "null"))))
      (setv document (workAreaJPanel.toDocument))
      (self.logUtil.putF (+ "Export: " (if (is-not (setx _js (. (DomHelper.getInstance) (toString document))) None) _js "null")) self "exportJMenuItem1ActionPerformed")
      (self.xslHelper.export file (+ (if (is-not MyFrame.TEMPLATE_EXPORT_PATH None) MyFrame.TEMPLATE_EXPORT_PATH "null") "/" (if (is-not self.JAVA_TEMPLATE None) self.JAVA_TEMPLATE "null")) document)
      (except [e Exception]
        (when (LOGGING.contains LOGGING.MENUEVENT)
          ((if (= (. (type self.guiLog) __name__) "GuiLog") (getattr self.guiLog "put_j4_1" self.guiLog.put) self.guiLog.put) self.commonStrings.EXCEPTION self "export" e))))
    None)
  (defn save [self]
    (import java.io.File [File])
    (import org.allbinary.dom.DomHelper [DomHelper])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface [WorkAreaJPanelInterface])
    (import org.allbinary.log.LOGGING [LOGGING])
    (try
      (setv workAreaJPanel (self.jTabbedPane.getSelectedComponent))
      (. (DomHelper.getInstance) (save (File (+ (if (is-not MyFrame.SAVE_PATH None) MyFrame.SAVE_PATH "null") "/" (if (is-not (setx _js (workAreaJPanel.getName)) None) _js "null") (if (is-not self.SAVEEXTENSION None) self.SAVEEXTENSION "null"))) (workAreaJPanel.toDocument)))
      (except [e Exception]
        (when (LOGGING.contains LOGGING.MENUEVENT)
          ((if (= (. (type self.guiLog) __name__) "GuiLog") (getattr self.guiLog "put_j4_1" self.guiLog.put) self.guiLog.put) self.commonStrings.EXCEPTION self self.commonStrings.SAVE e))))
    None)
  (defn onHashMap [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (setv angleIncrementInteger (hashMap.get 0))
    (setv totalRotationInteger (hashMap.get 1))
    (. (self.getSelectedWorkArea) (autoRotate (int angleIncrementInteger) (int totalRotationInteger)))
    None)
  (defn getSelectedWorkArea [self]
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface [WorkAreaJPanelInterface])
    (return (self.jTabbedPane.getSelectedComponent)))
  (defn updateSelectedWorkArea [self]
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface [WorkAreaJPanelInterface])
    (setv numberOfTabs (self.jTabbedPane.getTabCount))
    (for [index (range 0 numberOfTabs)]
      (setv workAreaJPanel (self.jTabbedPane.getComponentAt index))
      (workAreaJPanel.deselect))
    (setv workAreaJPanel (self.jTabbedPane.getSelectedComponent))
    (when (is-not workAreaJPanel None)
      (workAreaJPanel.select))
    None)
  (defn add [self #^ WorkAreaJPanelInterface newCanvasInterface]
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface [WorkAreaJPanelInterface])
    (import org.allbinary.log.LOGGING [LOGGING])
    (try
      (setv MyFrame.numberOfWorkAreas (if (!= MyFrame.numberOfWorkAreas 2147483647) (+ MyFrame.numberOfWorkAreas 1) (- 2147483648)))
      (when (= MyFrame.numberOfWorkAreas MyFrame.MAXWORKAREAS)
        (raise (Exception)))
      (self.jTabbedPane.addTab (newCanvasInterface.getName) newCanvasInterface)
      (self.jTabbedPane.setSelectedComponent newCanvasInterface)
      (setv animationThread (JavaThread :target newCanvasInterface.run))
      (animationThread.start)
      (self.updateSelectedWorkArea)
      (except [e Exception]
        (when (LOGGING.contains LOGGING.GRAPHICSCREATION)
          ((if (= (. (type self.guiLog) __name__) "GuiLog") (getattr self.guiLog "put_j4_1" self.guiLog.put) self.guiLog.put) self.commonStrings.EXCEPTION self "addNewCanvas" e))))
    None)
  (defn keyPressed [self #^ KeyEvent keyEvent]
    (. (self.getSelectedWorkArea) (keyPressed keyEvent))
    None)
  (defn keyReleased [self #^ KeyEvent keyEvent]
    None)
  (defn keyTyped [self #^ KeyEvent keyEvent]
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (import org.allbinary.math.AngleFactory [AngleFactory])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (AngleFactory.getInstance)
      (. (SmallIntegerSingletonFactory.getInstance) (init))
      (. (MyFrame) (show))
      (except [e Exception]
        (setv logUtil (LogUtil.getInstance))
        (logUtil.put (. (CommonStrings.getInstance) EXCEPTION) None "main" e)))
    None))

; from java.awt import *
; from java.io.File import File
; from java.util.HashMap import HashMap
; from javax.swing import *
; from org.allbinary.data.tree.dom.XslHelper import XslHelper
; from org.allbinary.dom.DomHelper import DomHelper
; from org.allbinary.graphics.j2me.dialog.NewWorkAreaJDialog import NewWorkAreaJDialog
; from org.allbinary.graphics.j2me.dialog.RotateJDialog import RotateJDialog
; from org.allbinary.graphics.j2me.workarea.WorkAreaDom import WorkAreaDom
; from org.allbinary.graphics.j2me.workarea.WorkAreaJPanel import WorkAreaJPanel
; from org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface import WorkAreaJPanelInterface
; from org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent import MyCanvasEvent
; from org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService import MyCanvasEventService
; from org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource import MyCanvasEventSource
; from org.allbinary.gui.dialog.FileJDialog import FileJDialog
; from org.allbinary.log.LOGGING import LOGGING
; from org.allbinary.logic.communication.log.GuiLog import GuiLog
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
; from org.allbinary.math.AngleFactory import AngleFactory
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.w3c.dom.Document import Document
; from java.awt.BorderLayout import BorderLayout
; from java.awt.Dimension import Dimension
; from java.awt.GridLayout import GridLayout
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from java.awt.event.KeyEvent import KeyEvent
; from java.awt.event.MouseAdapter import MouseAdapter
; from java.awt.event.MouseEvent import MouseEvent
; from java.awt.event.WindowAdapter import WindowAdapter
; from java.awt.event.WindowEvent import WindowEvent
; from javax.swing.JButton import JButton
; from javax.swing.JLabel import JLabel
; from javax.swing.JMenu import JMenu
; from javax.swing.JMenuBar import JMenuBar
; from javax.swing.JMenuItem import JMenuItem
; from javax.swing.JPanel import JPanel
; from javax.swing.JTabbedPane import JTabbedPane
; from javax.swing.JToolBar import JToolBar
; from javax.swing.event.ChangeEvent import ChangeEvent
; from javax.swing.event.ChangeListener import ChangeListener
(defn _MyFrame_SAVE_PATH []
  (return (+ (if (is-not MyFrame.PATH None) MyFrame.PATH "null") "/save")))

(lazy_static MyFrame "SAVE_PATH" _MyFrame_SAVE_PATH)
(defn _MyFrame_TEMPLATE_EXPORT_PATH []
  (return (+ (if (is-not MyFrame.PATH None) MyFrame.PATH "null") "/templates/export")))

(lazy_static MyFrame "TEMPLATE_EXPORT_PATH" _MyFrame_TEMPLATE_EXPORT_PATH)

