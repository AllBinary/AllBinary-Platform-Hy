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
; package org.allbinary.image.gui
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.gui.dialog.FileJDialogListenerInterface [FileJDialogListenerInterface])
; from javax.swing.JFrame import JFrame
(defclass [java_inherited_overloads] ImageToolJFrame [#* (java_bases JFrame FileJDialogListenerInterface)]
  (setv #^ ImageProcessorInputCompositeInterface imageProcessorInputCompositeInterface None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "fileJDialog" None))
    (. (vars self) (setdefault "imageProcessorInput" None))
    (. (vars self) (setdefault "analysisActionJDialog" None))
    (. (vars self) (setdefault "analyzeJMenuItem" None))
    (. (vars self) (setdefault "blueJLabel" None))
    (. (vars self) (setdefault "colorRangeJLabel" None))
    (. (vars self) (setdefault "createStripImageJMenuItem" None))
    (. (vars self) (setdefault "fileJMenu" None))
    (. (vars self) (setdefault "generateSpriteSplitterMenuItem" None))
    (. (vars self) (setdefault "generateRotationMenuItem" None))
    (. (vars self) (setdefault "generateMirrorSpriteMenuItem" None))
    (. (vars self) (setdefault "generateRotationSpriteJMenuItem" None))
    (. (vars self) (setdefault "greenJLabel" None))
    (. (vars self) (setdefault "jPanel1" None))
    (. (vars self) (setdefault "mainJMenuBar" None))
    (. (vars self) (setdefault "maxBlueJTextField" None))
    (. (vars self) (setdefault "maxGreenJTextField" None))
    (. (vars self) (setdefault "maxJLabel" None))
    (. (vars self) (setdefault "maxRedJTextField" None))
    (. (vars self) (setdefault "minBlueJTextField" None))
    (. (vars self) (setdefault "minGreenJTextField" None))
    (. (vars self) (setdefault "minJLabel" None))
    (. (vars self) (setdefault "minRedJTextField" None))
    (. (vars self) (setdefault "mirrorJMenuItem" None))
    (. (vars self) (setdefault "okJButton" None))
    (. (vars self) (setdefault "openImageJMenuItem" None))
    (. (vars self) (setdefault "processingJMenu" None))
    (. (vars self) (setdefault "redJLabel" None))
    (. (vars self) (setdefault "scaleImagesJMenuItem" None))
    (. (vars self) (setdefault "canvasImagesJMenuItem" None))
    (. (vars self) (setdefault "createIconImagesJMenuItem" None))
    (. (vars self) (setdefault "titleJLabel" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "fileJDialog" (vars self))
      (setv self.fileJDialog None))
    (when (not-in "imageProcessorInput" (vars self))
      (setv self.imageProcessorInput None))
    (when (not-in "analysisActionJDialog" (vars self))
      (setv self.analysisActionJDialog None))
    (when (not-in "analyzeJMenuItem" (vars self))
      (setv self.analyzeJMenuItem None))
    (when (not-in "blueJLabel" (vars self))
      (setv self.blueJLabel None))
    (when (not-in "colorRangeJLabel" (vars self))
      (setv self.colorRangeJLabel None))
    (when (not-in "createStripImageJMenuItem" (vars self))
      (setv self.createStripImageJMenuItem None))
    (when (not-in "fileJMenu" (vars self))
      (setv self.fileJMenu None))
    (when (not-in "generateSpriteSplitterMenuItem" (vars self))
      (setv self.generateSpriteSplitterMenuItem None))
    (when (not-in "generateRotationMenuItem" (vars self))
      (setv self.generateRotationMenuItem None))
    (when (not-in "generateMirrorSpriteMenuItem" (vars self))
      (setv self.generateMirrorSpriteMenuItem None))
    (when (not-in "generateRotationSpriteJMenuItem" (vars self))
      (setv self.generateRotationSpriteJMenuItem None))
    (when (not-in "greenJLabel" (vars self))
      (setv self.greenJLabel None))
    (when (not-in "jPanel1" (vars self))
      (setv self.jPanel1 None))
    (when (not-in "mainJMenuBar" (vars self))
      (setv self.mainJMenuBar None))
    (when (not-in "maxBlueJTextField" (vars self))
      (setv self.maxBlueJTextField None))
    (when (not-in "maxGreenJTextField" (vars self))
      (setv self.maxGreenJTextField None))
    (when (not-in "maxJLabel" (vars self))
      (setv self.maxJLabel None))
    (when (not-in "maxRedJTextField" (vars self))
      (setv self.maxRedJTextField None))
    (when (not-in "minBlueJTextField" (vars self))
      (setv self.minBlueJTextField None))
    (when (not-in "minGreenJTextField" (vars self))
      (setv self.minGreenJTextField None))
    (when (not-in "minJLabel" (vars self))
      (setv self.minJLabel None))
    (when (not-in "minRedJTextField" (vars self))
      (setv self.minRedJTextField None))
    (when (not-in "mirrorJMenuItem" (vars self))
      (setv self.mirrorJMenuItem None))
    (when (not-in "okJButton" (vars self))
      (setv self.okJButton None))
    (when (not-in "openImageJMenuItem" (vars self))
      (setv self.openImageJMenuItem None))
    (when (not-in "processingJMenu" (vars self))
      (setv self.processingJMenu None))
    (when (not-in "redJLabel" (vars self))
      (setv self.redJLabel None))
    (when (not-in "scaleImagesJMenuItem" (vars self))
      (setv self.scaleImagesJMenuItem None))
    (when (not-in "canvasImagesJMenuItem" (vars self))
      (setv self.canvasImagesJMenuItem None))
    (when (not-in "createIconImagesJMenuItem" (vars self))
      (setv self.createIconImagesJMenuItem None))
    (when (not-in "titleJLabel" (vars self))
      (setv self.titleJLabel None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.gui.dialog.FileJDialog [FileJDialog])
    (import org.allbinary.string.CommonPhoneStrings [CommonPhoneStrings])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (setv commonPhoneStrings (CommonPhoneStrings.getInstance))
    (self.setSize 640 480)
    (. (self.getMaxRedJTextField) (setText "255"))
    (. (self.getMaxGreenJTextField) (setText "255"))
    (. (self.getMaxBlueJTextField) (setText "255"))
    (. (self.getMinRedJTextField) (setText commonPhoneStrings.ZERO))
    (. (self.getMinGreenJTextField) (setText commonPhoneStrings.ZERO))
    (. (self.getMinBlueJTextField) (setText commonPhoneStrings.ZERO))
    (setv self.fileJDialog (FileJDialog))
    (self.fileJDialog.addFinishedListener self)
    None)
  (defn initComponents [self]
    (setv self.analysisActionJDialog (JDialog))
    (setv self.titleJLabel (JLabel))
    (setv self.colorRangeJLabel (JLabel))
    (setv self.redJLabel (JLabel))
    (setv self.minJLabel (JLabel))
    (setv self.maxJLabel (JLabel))
    (setv self.greenJLabel (JLabel))
    (setv self.blueJLabel (JLabel))
    (setv self.minRedJTextField (JTextField))
    (setv self.maxRedJTextField (JTextField))
    (setv self.maxGreenJTextField (JTextField))
    (setv self.minBlueJTextField (JTextField))
    (setv self.maxBlueJTextField (JTextField))
    (setv self.okJButton (JButton))
    (setv self.minGreenJTextField (JTextField))
    (setv self.jPanel1 (JPanel))
    (setv self.mainJMenuBar (JMenuBar))
    (setv self.fileJMenu (JMenu))
    (setv self.openImageJMenuItem (JMenuItem))
    (setv self.processingJMenu (JMenu))
    (setv self.analyzeJMenuItem (JMenuItem))
    (setv self.generateSpriteSplitterMenuItem (JMenuItem))
    (setv self.generateRotationMenuItem (JMenuItem))
    (setv self.generateMirrorSpriteMenuItem (JMenuItem))
    (setv self.generateRotationSpriteJMenuItem (JMenuItem))
    (setv self.createStripImageJMenuItem (JMenuItem))
    (setv self.mirrorJMenuItem (JMenuItem))
    (setv self.scaleImagesJMenuItem (JMenuItem))
    (setv self.canvasImagesJMenuItem (JMenuItem))
    (setv self.createIconImagesJMenuItem (JMenuItem))
    (self.analysisActionJDialog.setMinimumSize (Dimension 350 250))
    (self.titleJLabel.setText "              Color At Action Options            ")
    (self.colorRangeJLabel.setText "Color Range")
    (self.redJLabel.setText "Red:")
    (self.minJLabel.setText "Minimum")
    (self.maxJLabel.setText "Maximum")
    (self.greenJLabel.setText "Green:")
    (self.blueJLabel.setText "Blue:")
    (self.okJButton.setText "OK")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN68221 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "okJButtonActionPerformed") self _java_listener_owner) (okJButtonActionPerformed evt))
        None))
    (self.okJButton.addActionListener (_JavaListenerN68221))
    (setv analysisActionJDialogLayout (GroupLayout (self.analysisActionJDialog.getContentPane)))
    (. (self.analysisActionJDialog.getContentPane) (setLayout analysisActionJDialogLayout))
    (analysisActionJDialogLayout.setHorizontalGroup (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING)) (add (. (analysisActionJDialogLayout.createSequentialGroup) (addContainerGap) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING)) (add (. (analysisActionJDialogLayout.createSequentialGroup) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING)) (add self.blueJLabel) (add self.greenJLabel) (add self.redJLabel) (add self.colorRangeJLabel))) (add 29 29 29) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING)) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout TRAILING) self.minJLabel (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) 58 Short.MAX_VALUE) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout TRAILING) False) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING) self.minBlueJTextField) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING) self.minGreenJTextField) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING) self.minRedJTextField (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) 42 Short.MAX_VALUE) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING) self.okJButton))))) (addPreferredGap (. (__import__ "org.jdesktop.layout.LayoutStyle" :fromlist ["LayoutStyle"]) LayoutStyle RELATED)) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout TRAILING)) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING) (. (analysisActionJDialogLayout.createSequentialGroup) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout TRAILING) False) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING) self.maxRedJTextField) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING) (. (analysisActionJDialogLayout.createSequentialGroup) (add 1 1 1) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING)) (add self.maxBlueJTextField) (add self.maxGreenJTextField (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE) 43 (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE)))))))) (addPreferredGap (. (__import__ "org.jdesktop.layout.LayoutStyle" :fromlist ["LayoutStyle"]) LayoutStyle RELATED) 17 Short.MAX_VALUE))) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING) self.maxJLabel (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) 61 Short.MAX_VALUE))) (addContainerGap))) (add (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout TRAILING) (. (analysisActionJDialogLayout.createSequentialGroup) (add self.titleJLabel) (add 25 25 25)))))))))
    (analysisActionJDialogLayout.setVerticalGroup (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout LEADING)) (add (. (analysisActionJDialogLayout.createSequentialGroup) (add self.titleJLabel) (addPreferredGap (. (__import__ "org.jdesktop.layout.LayoutStyle" :fromlist ["LayoutStyle"]) LayoutStyle RELATED)) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout BASELINE)) (add self.minJLabel) (add self.colorRangeJLabel) (add self.maxJLabel))) (addPreferredGap (. (__import__ "org.jdesktop.layout.LayoutStyle" :fromlist ["LayoutStyle"]) LayoutStyle RELATED)) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout TRAILING)) (add self.redJLabel) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout BASELINE)) (add self.minRedJTextField (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE)) (add self.maxRedJTextField (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE)))))) (addPreferredGap (. (__import__ "org.jdesktop.layout.LayoutStyle" :fromlist ["LayoutStyle"]) LayoutStyle RELATED)) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout TRAILING)) (add self.greenJLabel) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout BASELINE)) (add self.minGreenJTextField (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE)) (add self.maxGreenJTextField (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE)))))) (addPreferredGap (. (__import__ "org.jdesktop.layout.LayoutStyle" :fromlist ["LayoutStyle"]) LayoutStyle RELATED)) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout TRAILING)) (add self.blueJLabel) (add (. (analysisActionJDialogLayout.createParallelGroup (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout BASELINE)) (add self.minBlueJTextField (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE)) (add self.maxBlueJTextField (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout PREFERRED_SIZE)))))) (add 16 16 16) (add self.okJButton) (addContainerGap (. (__import__ "org.jdesktop.layout.GroupLayout" :fromlist ["GroupLayout"]) GroupLayout DEFAULT_SIZE) Short.MAX_VALUE)))))
    (self.setDefaultCloseOperation WindowConstants.EXIT_ON_CLOSE)
    (. (self.getContentPane) (setLayout (GridLayout 1 0)))
    (self.jPanel1.setLayout (GridLayout 1 0))
    (. (self.getContentPane) (add self.jPanel1))
    (self.fileJMenu.setText "File")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72402 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "fileJMenuActionPerformed") self _java_listener_owner) (fileJMenuActionPerformed evt))
        None))
    (self.fileJMenu.addActionListener (_JavaListenerN72402))
    (self.openImageJMenuItem.setText "Open")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72541 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "openImageJMenuItemActionPerformed") self _java_listener_owner) (openImageJMenuItemActionPerformed evt))
        None))
    (self.openImageJMenuItem.addActionListener (_JavaListenerN72541))
    (self.fileJMenu.add self.openImageJMenuItem)
    (self.mainJMenuBar.add self.fileJMenu)
    (self.processingJMenu.setText "Processing")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72754 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "processingJMenuActionPerformed") self _java_listener_owner) (processingJMenuActionPerformed evt))
        None))
    (self.processingJMenu.addActionListener (_JavaListenerN72754))
    (self.analyzeJMenuItem.setText "Image Analyze")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72893 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "analyzeJMenuItemActionPerformed") self _java_listener_owner) (analyzeJMenuItemActionPerformed evt))
        None))
    (self.analyzeJMenuItem.addActionListener (_JavaListenerN72893))
    (self.processingJMenu.add self.analyzeJMenuItem)
    (self.generateMirrorSpriteMenuItem.setText "Mirror Sprite Generator")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73069 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "generateMirrorSpriteMenuItemActionPerformed") self _java_listener_owner) (generateMirrorSpriteMenuItemActionPerformed evt))
        None))
    (self.generateMirrorSpriteMenuItem.addActionListener (_JavaListenerN73069))
    (self.processingJMenu.add self.generateMirrorSpriteMenuItem)
    (self.generateRotationSpriteJMenuItem.setText "Rotation Sprite Generator")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73245 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "generateRotationSpriteJMenuItemActionPerformed") self _java_listener_owner) (generateRotationSpriteJMenuItemActionPerformed evt))
        None))
    (self.generateRotationSpriteJMenuItem.addActionListener (_JavaListenerN73245))
    (self.processingJMenu.add self.generateRotationSpriteJMenuItem)
    (self.generateSpriteSplitterMenuItem.setText "Sprite Splitter Generator")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73421 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "generateSpriteSplitterMenuItemActionPerformed") self _java_listener_owner) (generateSpriteSplitterMenuItemActionPerformed evt))
        None))
    (self.generateSpriteSplitterMenuItem.addActionListener (_JavaListenerN73421))
    (self.processingJMenu.add self.generateSpriteSplitterMenuItem)
    (self.generateRotationMenuItem.setText "Rotate Image Generator")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73597 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "generateRotationMenuItemActionPerformed") self _java_listener_owner) (generateRotationMenuItemActionPerformed evt))
        None))
    (self.generateRotationMenuItem.addActionListener (_JavaListenerN73597))
    (self.processingJMenu.add self.generateRotationMenuItem)
    (self.createStripImageJMenuItem.setText "Multi Image Unifier")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73773 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "createStripImageJMenuItemActionPerformed") self _java_listener_owner) (createStripImageJMenuItemActionPerformed evt))
        None))
    (self.createStripImageJMenuItem.addActionListener (_JavaListenerN73773))
    (self.processingJMenu.add self.createStripImageJMenuItem)
    (self.mirrorJMenuItem.setText "Mirror Image(s)")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN73949 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "mirrorJMenuItemActionPerformed") self _java_listener_owner) (mirrorJMenuItemActionPerformed evt))
        None))
    (self.mirrorJMenuItem.addActionListener (_JavaListenerN73949))
    (self.processingJMenu.add self.mirrorJMenuItem)
    (self.scaleImagesJMenuItem.setText "Scale Image(s)")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN74125 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "scaleImagesJMenuItemActionPerformed") self _java_listener_owner) (scaleImagesJMenuItemActionPerformed evt))
        None))
    (self.scaleImagesJMenuItem.addActionListener (_JavaListenerN74125))
    (self.processingJMenu.add self.scaleImagesJMenuItem)
    (self.canvasImagesJMenuItem.setText "Canvas Image(s)")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN74301 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "canvasImagesJMenuItemActionPerformed") self _java_listener_owner) (canvasImagesJMenuItemActionPerformed evt))
        None))
    (self.canvasImagesJMenuItem.addActionListener (_JavaListenerN74301))
    (self.processingJMenu.add self.canvasImagesJMenuItem)
    (self.createIconImagesJMenuItem.setText "Create Icon Image(s)")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN74477 [ActionListener]
      (defn actionPerformed [self evt]
        (. (if (hasattr self "createIconsJMenuItemActionPerformed") self _java_listener_owner) (createIconsJMenuItemActionPerformed evt))
        None))
    (self.createIconImagesJMenuItem.addActionListener (_JavaListenerN74477))
    (self.processingJMenu.add self.createIconImagesJMenuItem)
    (self.mainJMenuBar.add self.processingJMenu)
    (self.setJMenuBar self.mainJMenuBar)
    (self.pack)
    None)
  (defn createStripImageJMenuItemActionPerformed [self evt]
    (import org.allbinary.image.gui.ImageUnifierJPanel [ImageUnifierJPanel])
    (try
      (setv imageUnifierJPanel (ImageUnifierJPanel self.imageProcessorInput))
      (self.jPanel1.removeAll)
      (self.jPanel1.add imageUnifierJPanel)
      (self.jPanel1.updateUI)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface imageUnifierJPanel)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "createStripImageJMenuItemActionPerformed" e)))
    None)
  (defn okJButtonActionPerformed [self evt]
    (import org.allbinary.image.gui.ImageAnalysisResultsJPanel [ImageAnalysisResultsJPanel])
    (import org.allbinary.media.image.analysis.ImageAnalysis [ImageAnalysis])
    (import org.allbinary.media.image.analysis.ImageAnalysisResults [ImageAnalysisResults])
    (try
      (self.logUtil.putF "Starting" self "okJButtonActionPerformed")
      (setv imageAnalysisResultsArray (. (ImageAnalysis.getInstance) (process (self.imageProcessorInput.getBufferedImageArray) (self.getColorRangeInterface))))
      (self.jPanel1.removeAll)
      (self.jPanel1.add (ImageAnalysisResultsJPanel imageAnalysisResultsArray))
      (self.jPanel1.updateUI)
      (self.analysisActionJDialog.setVisible False)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface None)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "okJButtonActionPerformed" e)))
    None)
  (defn processingJMenuActionPerformed [self evt]
    None)
  (defn openImageJMenuItemActionPerformed [self evt]
    (try
      (self.logUtil.putF "Starting" self "openImageJMenuItemActionPerformed")
      (self.fileJDialog.setVisible True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "openImageJMenuItemActionPerformed" e)))
    None)
  (defn onFiles [self files]
    (import java.io.File [File])
    (import java.util.Comparator [Comparator])
    (import org.allbinary.media.image.ImageProcessorInput [ImageProcessorInput])
    (try
      (self.logUtil.putF (+ "Reading " (str (len files)) " files.") self "onFiles")
      (setv _java_listener_owner self)
      (defclass _JavaListenerN75892 [Comparator]
        (defn compare [self file1 file2]
          (import java.io.File [File])
          (setv fileNameIndexValue1 (. (if (hasattr self "extractIndexNumberIfAnyFromFileName") self _java_listener_owner) (extractIndexNumberIfAnyFromFileName (file1.getName))))
          (setv fileNameIndexValue2 (. (if (hasattr self "extractIndexNumberIfAnyFromFileName") self _java_listener_owner) (extractIndexNumberIfAnyFromFileName (file2.getName))))
          (return (- fileNameIndexValue1 fileNameIndexValue2)))
        (defn extractIndexNumberIfAnyFromFileName [self name]
          (setv i 0)
          (try
            (setv start (+ (name.rfind "_") 1))
            (setv end (name.rfind "."))
            (setv number (cut name start end None))
            (setv i (int number))
            (except [e Exception]
              (setv i 0)))
          (return i)))
      (Arrays.sort files (_JavaListenerN75892))
      (setv bufferedImageArray (* [None] (len files)))
      (for [index (range 0 (len files))]
        (setv (get bufferedImageArray index) (ImageIO.read (get files index)))
        (when (is (get bufferedImageArray index) None)
          (raise (Exception (+ "Unable to read file: " (str (. (get files index) (getPath))))))))
      (setv self.imageProcessorInput (ImageProcessorInput files bufferedImageArray))
      (self.fileJDialog.setVisible False)
      (when (is-not ImageToolJFrame.imageProcessorInputCompositeInterface None)
        (ImageToolJFrame.imageProcessorInputCompositeInterface.setImageProcessorInput self.imageProcessorInput))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onFiles" e)))
    None)
  (defn fileJMenuActionPerformed [self evt]
    None)
  (defn analyzeJMenuItemActionPerformed [self evt]
    (try
      (self.logUtil.putF "Starting" self "analyzeJMenuItemActionPerformed")
      (self.analysisActionJDialog.setVisible True)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "analyzeJMenuItemActionPerformed" e)))
    None)
  (defn generateRotationSpriteJMenuItemActionPerformed [self evt]
    (import org.allbinary.image.gui.RotationSpriteImageJPanel [RotationSpriteImageJPanel])
    (try
      (self.logUtil.putF "Starting" self "generateRotationSpriteJMenuItemActionPerformed")
      (setv spriteImageJPanel (RotationSpriteImageJPanel self.imageProcessorInput))
      (self.jPanel1.removeAll)
      (self.jPanel1.add spriteImageJPanel)
      (self.jPanel1.updateUI)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface spriteImageJPanel)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "generateRotationSpriteJMenuItemActionPerformed" e)))
    None)
  (defn generateSpriteSplitterMenuItemActionPerformed [self evt]
    (import org.allbinary.image.gui.SpriteSplitterImageJPanel [SpriteSplitterImageJPanel])
    (try
      (self.logUtil.putF "Starting" self "generateRotationSpriteJMenuItemActionPerformed")
      (setv imageJPanel (SpriteSplitterImageJPanel self.imageProcessorInput))
      (self.jPanel1.removeAll)
      (self.jPanel1.add imageJPanel)
      (self.jPanel1.updateUI)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface imageJPanel)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "generateRotationMenuItemActionPerformed" e)))
    None)
  (defn generateRotationMenuItemActionPerformed [self evt]
    (import org.allbinary.image.gui.RotationImageJPanel [RotationImageJPanel])
    (try
      (self.logUtil.putF "Starting" self "generateRotationSpriteJMenuItemActionPerformed")
      (setv rotationImageJPanel (RotationImageJPanel self.imageProcessorInput))
      (self.jPanel1.removeAll)
      (self.jPanel1.add rotationImageJPanel)
      (self.jPanel1.updateUI)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface rotationImageJPanel)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "generateRotationMenuItemActionPerformed" e)))
    None)
  (defn scaleImagesJMenuItemActionPerformed [self evt]
    (import org.allbinary.image.gui.ResizeImageJPanel [ResizeImageJPanel])
    (try
      (self.logUtil.putF self.commonStrings.START self "scaleImagesJMenuItemActionPerformed")
      (setv resizeImageJPanel (ResizeImageJPanel self.imageProcessorInput))
      (self.jPanel1.removeAll)
      (self.jPanel1.add resizeImageJPanel)
      (self.jPanel1.updateUI)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface resizeImageJPanel)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "scaleImagesJMenuItemActionPerformed" e)))
    None)
  (defn createIconsJMenuItemActionPerformed [self evt]
    (import org.allbinary.image.gui.CreateIconImagesJPanel [CreateIconImagesJPanel])
    (try
      (self.logUtil.putF self.commonStrings.START self "createIconsJMenuItemActionPerformed")
      (setv createIconImagesJPanel (CreateIconImagesJPanel self.imageProcessorInput))
      (self.jPanel1.removeAll)
      (self.jPanel1.add createIconImagesJPanel)
      (self.jPanel1.updateUI)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface createIconImagesJPanel)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "scaleImagesJMenuItemActionPerformed" e)))
    None)
  (defn canvasImagesJMenuItemActionPerformed [self evt]
    (import org.allbinary.image.gui.CanvasImageJPanel [CanvasImageJPanel])
    (try
      (self.logUtil.putF self.commonStrings.START self "canvasImagesJMenuItemActionPerformed")
      (setv resizeImageJPanel (CanvasImageJPanel self.imageProcessorInput))
      (self.jPanel1.removeAll)
      (self.jPanel1.add resizeImageJPanel)
      (self.jPanel1.updateUI)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface resizeImageJPanel)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "scaleImagesJMenuItemActionPerformed" e)))
    None)
  (defn generateMirrorSpriteMenuItemActionPerformed [self evt]
    (import org.allbinary.image.gui.MirrorSpriteImageJPanel [MirrorSpriteImageJPanel])
    (try
      (self.logUtil.putF "Starting" self "generateMirrorSpriteJMenuItemActionPerformed")
      (setv spriteImageJPanel (MirrorSpriteImageJPanel self.imageProcessorInput))
      (self.jPanel1.removeAll)
      (self.jPanel1.add spriteImageJPanel)
      (self.jPanel1.updateUI)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface spriteImageJPanel)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "generateMirrorSpriteJMenuItemActionPerformed" e)))
    None)
  (defn mirrorJMenuItemActionPerformed [self evt]
    (import org.allbinary.image.gui.MirrorImageJPanel [MirrorImageJPanel])
    (try
      (self.logUtil.putF "Starting" self "generateMirrorJMenuItemActionPerformed")
      (setv mirrorImageJPanel (MirrorImageJPanel self.imageProcessorInput))
      (self.jPanel1.removeAll)
      (self.jPanel1.add mirrorImageJPanel)
      (self.jPanel1.updateUI)
      (setv ImageToolJFrame.imageProcessorInputCompositeInterface mirrorImageJPanel)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "generateMirrorJMenuItemActionPerformed" e)))
    None)
  (defn getColorRangeInterface [self]
    (import org.allbinary.media.image.analysis.ColorRange [ColorRange])
    (import org.allbinary.media.image.analysis.ColorRangeInterface [ColorRangeInterface])
    (setv colorRangeInterface (ColorRange))
    (colorRangeInterface.setMinRed (int (int (. (self.getMinRedJTextField) (getText)))))
    (colorRangeInterface.setMaxRed (int (int (. (self.getMaxRedJTextField) (getText)))))
    (colorRangeInterface.setMinGreen (int (int (. (self.getMinGreenJTextField) (getText)))))
    (colorRangeInterface.setMaxGreen (int (int (. (self.getMaxGreenJTextField) (getText)))))
    (colorRangeInterface.setMinBlue (int (int (. (self.getMinBlueJTextField) (getText)))))
    (colorRangeInterface.setMaxBlue (int (int (. (self.getMaxBlueJTextField) (getText)))))
    (return colorRangeInterface))
  (defn getMaxBlueJTextField [self]
    (return self.maxBlueJTextField))
  (defn setMaxBlueJTextField [self maxBlueJTextField]
    (setv self.maxBlueJTextField self.maxBlueJTextField)
    None)
  (defn getMaxGreenJTextField [self]
    (return self.maxGreenJTextField))
  (defn setMaxGreenJTextField [self maxGreenJTextField]
    (setv self.maxGreenJTextField self.maxGreenJTextField)
    None)
  (defn getMaxRedJTextField [self]
    (return self.maxRedJTextField))
  (defn setMaxRedJTextField [self maxRedJTextField]
    (setv self.maxRedJTextField self.maxRedJTextField)
    None)
  (defn getMinBlueJTextField [self]
    (return self.minBlueJTextField))
  (defn setMinBlueJTextField [self minBlueJTextField]
    (setv self.minBlueJTextField self.minBlueJTextField)
    None)
  (defn getMinGreenJTextField [self]
    (return self.minGreenJTextField))
  (defn setMinGreenJTextField [self minGreenJTextField]
    (setv self.minGreenJTextField self.minGreenJTextField)
    None)
  (defn getMinRedJTextField [self]
    (return self.minRedJTextField))
  (defn setMinRedJTextField [self minRedJTextField]
    (setv self.minRedJTextField self.minRedJTextField)
    None))

; from java.awt.image.BufferedImage import BufferedImage
; from java.io.File import File
; from java.util.Arrays import Arrays
; from java.util.Comparator import Comparator
; from javax.imageio.ImageIO import ImageIO
; from org.allbinary.gui.dialog.FileJDialog import FileJDialog
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.media.image.ImageProcessorInput import ImageProcessorInput
; from org.allbinary.media.image.ImageProcessorInputCompositeInterface import ImageProcessorInputCompositeInterface
; from org.allbinary.media.image.analysis.ColorRange import ColorRange
; from org.allbinary.media.image.analysis.ColorRangeInterface import ColorRangeInterface
; from org.allbinary.media.image.analysis.ImageAnalysis import ImageAnalysis
; from org.allbinary.media.image.analysis.ImageAnalysisResults import ImageAnalysisResults
; from org.allbinary.string.CommonPhoneStrings import CommonPhoneStrings
; from org.allbinary.string.CommonStrings import CommonStrings
; from java.awt.Dimension import Dimension
; from java.awt.GridLayout import GridLayout
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from javax.swing.JButton import JButton
; from javax.swing.JDialog import JDialog
; from javax.swing.JLabel import JLabel
; from javax.swing.JMenu import JMenu
; from javax.swing.JMenuBar import JMenuBar
; from javax.swing.JMenuItem import JMenuItem
; from javax.swing.JPanel import JPanel
; from javax.swing.JTextField import JTextField
; from javax.swing.WindowConstants import WindowConstants
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.util.Arrays [Arrays])

