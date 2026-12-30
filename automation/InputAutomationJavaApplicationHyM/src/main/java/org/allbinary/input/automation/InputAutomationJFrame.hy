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
; package org.allbinary.input.automation
(import __future__ [annotations])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import threading)
(import java.lang.JavaRuntimeStatic [java_bases])
; from javax.help.event.HelpSetListener import HelpSetListener
(import bundle.input.automation.module.configuration.InputAutomationConfigurationModuleChangeListener [InputAutomationConfigurationModuleChangeListener])
(import bundle.input.automation.robot.InputAutomationRobotChangeListener [InputAutomationRobotChangeListener])
; from javax.swing.JFrame import JFrame
(defclass [java_inherited_overloads] InputAutomationJFrame [#* (java_bases JFrame InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener)]
  (setv #^ InputAutomationJFrame INPUTAUTOMATION_JFRAME None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "commonStrings" None))
    (. (vars self) (setdefault "inputAutomationModuleConfigurations" None))
    (. (vars self) (setdefault "inputAutomationModuleFactory" None))
    (. (vars self) (setdefault "inputAutomationModuleInterface" None))
    (. (vars self) (setdefault "runnableInterface" None))
    (. (vars self) (setdefault "thread" None))
    (. (vars self) (setdefault "helpSet" None))
    (. (vars self) (setdefault "uri" None))
    (. (vars self) (setdefault "aboutJMenuItem" None))
    (. (vars self) (setdefault "automationModuleConfigurationJPanel" None))
    (. (vars self) (setdefault "gameRobotJTabbedPane" None))
    (. (vars self) (setdefault "helpJMenuItem" None))
    (. (vars self) (setdefault "inputAutomationModuleJList" None))
    (. (vars self) (setdefault "inputAutomationModuleJPanel" None))
    (. (vars self) (setdefault "jScrollPane1" None))
    (. (vars self) (setdefault "mainJMenuBar" None))
    (. (vars self) (setdefault "modulesJMenuItem" None))
    (. (vars self) (setdefault "noModuleSelectedJDialog" None))
    (. (vars self) (setdefault "noModuleSelectedJLabel" None))
    (. (vars self) (setdefault "optionsJMenu" None))
    (. (vars self) (setdefault "processingJMenu" None))
    (. (vars self) (setdefault "startJMenuItem" None))
    (. (vars self) (setdefault "stopJMenuItem" None))
    (. (vars self) (setdefault "stopOnFocusJCheckBoxMenuItem" None))
    (. (vars self) (setdefault "subscriptionJMenuItem" None))
    (. (vars self) (setdefault "toolsJMenu" None))
    (. (vars self) (setdefault "updatesJMenuItem" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations [InputAutomationModuleConfigurations])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.inputAutomationModuleConfigurations (InputAutomationModuleConfigurations))
    (when (not-in "inputAutomationModuleFactory" (vars self))
      (setv self.inputAutomationModuleFactory None))
    (when (not-in "inputAutomationModuleInterface" (vars self))
      (setv self.inputAutomationModuleInterface None))
    (when (not-in "runnableInterface" (vars self))
      (setv self.runnableInterface None))
    (when (not-in "thread" (vars self))
      (setv self.thread None))
    (when (not-in "helpSet" (vars self))
      (setv self.helpSet None))
    (setv self.uri (URI "http://geocities.com/allbinary/"))
    (when (not-in "aboutJMenuItem" (vars self))
      (setv self.aboutJMenuItem None))
    (when (not-in "automationModuleConfigurationJPanel" (vars self))
      (setv self.automationModuleConfigurationJPanel None))
    (when (not-in "gameRobotJTabbedPane" (vars self))
      (setv self.gameRobotJTabbedPane None))
    (when (not-in "helpJMenuItem" (vars self))
      (setv self.helpJMenuItem None))
    (when (not-in "inputAutomationModuleJList" (vars self))
      (setv self.inputAutomationModuleJList None))
    (when (not-in "inputAutomationModuleJPanel" (vars self))
      (setv self.inputAutomationModuleJPanel None))
    (when (not-in "jScrollPane1" (vars self))
      (setv self.jScrollPane1 None))
    (when (not-in "mainJMenuBar" (vars self))
      (setv self.mainJMenuBar None))
    (when (not-in "modulesJMenuItem" (vars self))
      (setv self.modulesJMenuItem None))
    (when (not-in "noModuleSelectedJDialog" (vars self))
      (setv self.noModuleSelectedJDialog None))
    (when (not-in "noModuleSelectedJLabel" (vars self))
      (setv self.noModuleSelectedJLabel None))
    (when (not-in "optionsJMenu" (vars self))
      (setv self.optionsJMenu None))
    (when (not-in "processingJMenu" (vars self))
      (setv self.processingJMenu None))
    (when (not-in "startJMenuItem" (vars self))
      (setv self.startJMenuItem None))
    (when (not-in "stopJMenuItem" (vars self))
      (setv self.stopJMenuItem None))
    (when (not-in "stopOnFocusJCheckBoxMenuItem" (vars self))
      (setv self.stopOnFocusJCheckBoxMenuItem None))
    (when (not-in "subscriptionJMenuItem" (vars self))
      (setv self.subscriptionJMenuItem None))
    (when (not-in "toolsJMenu" (vars self))
      (setv self.toolsJMenu None))
    (when (not-in "updatesJMenuItem" (vars self))
      (setv self.updatesJMenuItem None))
    None)
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import java.net.URL [URL])
    (import org.allbinary.logic.java.help.JavaHelpUtil [JavaHelpUtil])
    (. (super) (__init__))
    (__class__._init_fields self)
    (self.initComponents)
    (setv url (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type self) "/help/Help.hs" False)))
    (self.logUtil.putF (+ "URL: " (java_str url)) self self.commonStrings.CONSTRUCTOR)
    (setv self.helpSet (. (JavaHelpUtil.getInstance) (getHelpSet url)))
    (setv url (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (classResource (type self) "/resources/allbinaryicon8bit.jpg" False)))
    (setv imageIcon (ImageIcon url))
    (self.setIconImage (imageIcon.getImage))
    (self.init)
    None)
  (defn helpSetAdded [self #^ HelpSetEvent helpSetEvent]
    (self.helpSet.add (helpSetEvent.getHelpSet))
    None)
  (defn helpSetRemoved [self #^ HelpSetEvent helpSetEvent]
    (self.helpSet.remove (helpSetEvent.getHelpSet))
    None)
  (defn init [self]
    (import java.util.List [List])
    (import org.allbinary.gui.swing.workers.JListSwingWorker [JListSwingWorker])
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory [InputAutomationConfigurationFactory])
    (import org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory [InputAutomationModuleFactoryFactory])
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations [InputAutomationModuleConfigurations])
    (import org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory [InputAutomationClientInformationFactory])
    (setv inputAutomationConfigurationFactory (InputAutomationConfigurationFactory.getInstance))
    (inputAutomationConfigurationFactory.init (InputAutomationClientInformationFactory.getInstance))
    (setv inputAutomationModuleConfigurationList (inputAutomationConfigurationFactory.inputAutomationConfiguration.getInputAutomationModuleConfigurationList))
    (if (is inputAutomationModuleConfigurationList None)
      None
      (setv self.inputAutomationModuleConfigurations (InputAutomationModuleConfigurations inputAutomationModuleConfigurationList)))
    (setv self.inputAutomationModuleFactory (InputAutomationModuleFactoryFactory self.inputAutomationModuleConfigurations self))
    (. (JListSwingWorker self.inputAutomationModuleJList (self.inputAutomationModuleFactory.getListModel)) (execute))
    (self.gameRobotJTabbedPane.setEnabledAt 1 False)
    (self.gameRobotJTabbedPane.setSelectedIndex 0)
    None)
  (defn initComponents [self]
    (setv self.noModuleSelectedJDialog (JDialog))
    (setv self.noModuleSelectedJLabel (JLabel))
    (setv self.gameRobotJTabbedPane (JTabbedPane))
    (setv self.inputAutomationModuleJPanel (JPanel))
    (setv self.jScrollPane1 (JScrollPane))
    (setv self.inputAutomationModuleJList (JList))
    (setv self.automationModuleConfigurationJPanel (JPanel))
    (setv self.mainJMenuBar (JMenuBar))
    (setv self.processingJMenu (JMenu))
    (setv self.startJMenuItem (JMenuItem))
    (setv self.stopJMenuItem (JMenuItem))
    (setv self.optionsJMenu (JMenu))
    (setv self.stopOnFocusJCheckBoxMenuItem (JCheckBoxMenuItem))
    (setv self.toolsJMenu (JMenu))
    (setv self.helpJMenuItem (JMenuItem))
    (setv self.updatesJMenuItem (JMenuItem))
    (setv self.subscriptionJMenuItem (JMenuItem))
    (setv self.modulesJMenuItem (JMenuItem))
    (setv self.aboutJMenuItem (JMenuItem))
    (self.noModuleSelectedJDialog.setMinimumSize (Dimension 200 100))
    (self.noModuleSelectedJLabel.setText "Please Select A Module")
    (setv noModuleSelectedJDialogLayout (GroupLayout (self.noModuleSelectedJDialog.getContentPane)))
    (. (self.noModuleSelectedJDialog.getContentPane) (setLayout noModuleSelectedJDialogLayout))
    (noModuleSelectedJDialogLayout.setHorizontalGroup (. (noModuleSelectedJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (noModuleSelectedJDialogLayout.createSequentialGroup) (addContainerGap) (addComponent self.noModuleSelectedJLabel) (addContainerGap GroupLayout.DEFAULT_SIZE 32767)))))
    (noModuleSelectedJDialogLayout.setVerticalGroup (. (noModuleSelectedJDialogLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.noModuleSelectedJLabel GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 48 32767)))
    (self.setDefaultCloseOperation WindowConstants.EXIT_ON_CLOSE)
    (self.setMinimumSize (Dimension 325 215))
    (self.setResizable False)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69680 [WindowFocusListener]
      (defn windowGainedFocus [self #^ WindowEvent evt]
        (. (if (hasattr self "formWindowGainedFocus") self _java_listener_owner) (formWindowGainedFocus evt))
        None)
      (defn windowLostFocus [self #^ WindowEvent evt]
        (. (if (hasattr self "formWindowLostFocus") self _java_listener_owner) (formWindowLostFocus evt))
        None))
    (self.addWindowFocusListener (_JavaListenerN69680))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN69846 [FocusAdapter]
      (defn focusGained [self #^ FocusEvent evt]
        (. (if (hasattr self "formFocusGained") self _java_listener_owner) (formFocusGained evt))
        None)
      (defn focusLost [self #^ FocusEvent evt]
        (. (if (hasattr self "formFocusLost") self _java_listener_owner) (formFocusLost evt))
        None))
    (self.addFocusListener (_JavaListenerN69846))
    (self.gameRobotJTabbedPane.setMinimumSize (Dimension 320 200))
    (self.inputAutomationModuleJList.setMinimumSize (Dimension 200 0))
    (setv _java_listener_owner self)
    (defclass _JavaListenerN70121 [ListSelectionListener]
      (defn valueChanged [self #^ ListSelectionEvent evt]
        (. (if (hasattr self "inputAutomationModuleJListValueChanged") self _java_listener_owner) (inputAutomationModuleJListValueChanged evt))
        None))
    (self.inputAutomationModuleJList.addListSelectionListener (_JavaListenerN70121))
    (self.jScrollPane1.setViewportView self.inputAutomationModuleJList)
    (setv inputAutomationModuleJPanelLayout (GroupLayout self.inputAutomationModuleJPanel))
    (self.inputAutomationModuleJPanel.setLayout inputAutomationModuleJPanelLayout)
    (inputAutomationModuleJPanelLayout.setHorizontalGroup (. (inputAutomationModuleJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (inputAutomationModuleJPanelLayout.createSequentialGroup) (addComponent self.jScrollPane1 GroupLayout.PREFERRED_SIZE 199 GroupLayout.PREFERRED_SIZE) (addContainerGap 367 32767)))))
    (inputAutomationModuleJPanelLayout.setVerticalGroup (. (inputAutomationModuleJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGroup (. (inputAutomationModuleJPanelLayout.createSequentialGroup) (addComponent self.jScrollPane1 GroupLayout.PREFERRED_SIZE 330 GroupLayout.PREFERRED_SIZE) (addContainerGap GroupLayout.DEFAULT_SIZE 32767)))))
    (self.gameRobotJTabbedPane.addTab "Modules" self.inputAutomationModuleJPanel)
    (setv automationModuleConfigurationJPanelLayout (GroupLayout self.automationModuleConfigurationJPanel))
    (self.automationModuleConfigurationJPanel.setLayout automationModuleConfigurationJPanelLayout)
    (automationModuleConfigurationJPanelLayout.setHorizontalGroup (. (automationModuleConfigurationJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 566 32767)))
    (automationModuleConfigurationJPanelLayout.setVerticalGroup (. (automationModuleConfigurationJPanelLayout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 334 32767)))
    (self.gameRobotJTabbedPane.addTab "Configuration" self.automationModuleConfigurationJPanel)
    (self.processingJMenu.setText "Processing")
    (self.processingJMenu.setToolTipText "Set module processing state")
    (self.startJMenuItem.setText self.commonStrings.START)
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71194 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "startJMenuItemActionPerformed") self _java_listener_owner) (startJMenuItemActionPerformed evt))
        None))
    (self.startJMenuItem.addActionListener (_JavaListenerN71194))
    (self.processingJMenu.add self.startJMenuItem)
    (self.stopJMenuItem.setText "Stop")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71370 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "stopJMenuItemActionPerformed") self _java_listener_owner) (stopJMenuItemActionPerformed evt))
        None))
    (self.stopJMenuItem.addActionListener (_JavaListenerN71370))
    (self.processingJMenu.add self.stopJMenuItem)
    (self.mainJMenuBar.add self.processingJMenu)
    (self.optionsJMenu.setText "Options")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71583 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "optionsJMenuActionPerformed") self _java_listener_owner) (optionsJMenuActionPerformed evt))
        None))
    (self.optionsJMenu.addActionListener (_JavaListenerN71583))
    (self.stopOnFocusJCheckBoxMenuItem.setSelected True)
    (self.stopOnFocusJCheckBoxMenuItem.setEnabled False)
    (self.stopOnFocusJCheckBoxMenuItem.setLabel "Stop Module On Focus")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN71782 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "stopOnFocusJCheckBoxMenuItemActionPerformed") self _java_listener_owner) (stopOnFocusJCheckBoxMenuItemActionPerformed evt))
        None))
    (self.stopOnFocusJCheckBoxMenuItem.addActionListener (_JavaListenerN71782))
    (self.optionsJMenu.add self.stopOnFocusJCheckBoxMenuItem)
    (self.mainJMenuBar.add self.optionsJMenu)
    (self.toolsJMenu.setText "Help")
    (self.helpJMenuItem.setText "Help")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72025 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "helpJMenuItemActionPerformed") self _java_listener_owner) (helpJMenuItemActionPerformed evt))
        None))
    (self.helpJMenuItem.addActionListener (_JavaListenerN72025))
    (self.toolsJMenu.add self.helpJMenuItem)
    (self.updatesJMenuItem.setText "Updates")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72201 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "updatesJMenuItemActionPerformed") self _java_listener_owner) (updatesJMenuItemActionPerformed evt))
        None))
    (self.updatesJMenuItem.addActionListener (_JavaListenerN72201))
    (self.toolsJMenu.add self.updatesJMenuItem)
    (self.subscriptionJMenuItem.setText "Subscription")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72377 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "subscriptionJMenuItemActionPerformed") self _java_listener_owner) (subscriptionJMenuItemActionPerformed evt))
        None))
    (self.subscriptionJMenuItem.addActionListener (_JavaListenerN72377))
    (self.toolsJMenu.add self.subscriptionJMenuItem)
    (self.modulesJMenuItem.setText "Module Manager")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72553 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "modulesJMenuItemActionPerformed") self _java_listener_owner) (modulesJMenuItemActionPerformed evt))
        None))
    (self.modulesJMenuItem.addActionListener (_JavaListenerN72553))
    (self.toolsJMenu.add self.modulesJMenuItem)
    (self.aboutJMenuItem.setText "About")
    (setv _java_listener_owner self)
    (defclass _JavaListenerN72729 [ActionListener]
      (defn actionPerformed [self #^ ActionEvent evt]
        (. (if (hasattr self "aboutJMenuItemActionPerformed") self _java_listener_owner) (aboutJMenuItemActionPerformed evt))
        None))
    (self.aboutJMenuItem.addActionListener (_JavaListenerN72729))
    (self.toolsJMenu.add self.aboutJMenuItem)
    (self.mainJMenuBar.add self.toolsJMenu)
    (self.setJMenuBar self.mainJMenuBar)
    (setv layout (GroupLayout (self.getContentPane)))
    (. (self.getContentPane) (setLayout layout))
    (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.gameRobotJTabbedPane GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 571 32767)))
    (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addComponent self.gameRobotJTabbedPane GroupLayout.Alignment.TRAILING GroupLayout.DEFAULT_SIZE 359 32767)))
    (self.pack)
    None)
  (defn subscriptionJMenuItemActionPerformed [self #^ ActionEvent evt]
    (try
      (. (Desktop.getDesktop) (browse self.uri))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "subscriptionJMenuItemActionPerformed" e)))
    None)
  (defn updatesJMenuItemActionPerformed [self #^ ActionEvent evt]
    (try
      (. (Desktop.getDesktop) (browse self.uri))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "updatesJMenuItemActionPerformed" e)))
    None)
  (defn aboutJMenuItemActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.gui.dialog.BasicTextJDialog [BasicTextJDialog])
    (setv textJDialog (BasicTextJDialog "Copyright (c) 2002-2007 AllBinary"))
    (textJDialog.setVisible True)
    (textJDialog.setLocationRelativeTo self)
    None)
  (defn modulesJMenuItemActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.input.automation.osgi.DesktopBundle [DesktopBundle])
    (try
      (. (DesktopBundle) (start))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "modulesJMenuItemActionPerformed" e)))
    None)
  (defn helpJMenuItemActionPerformed [self #^ ActionEvent evt]
    (import org.allbinary.logic.java.help.JavaHelpUtil [JavaHelpUtil])
    (. (JavaHelpUtil.getInstance) (show self.helpSet))
    None)
  (defn stopOnFocusJCheckBoxMenuItemActionPerformed [self #^ ActionEvent evt]
    None)
  (defn optionsJMenuActionPerformed [self #^ ActionEvent evt]
    None)
  (defn formWindowLostFocus [self #^ WindowEvent evt]
    (self.logUtil.putF "Nothing" self "focusLost")
    None)
  (defn formWindowGainedFocus [self #^ WindowEvent evt]
    (when (java_predicate self.stopOnFocusJCheckBoxMenuItem "isSelected")
      (self.logUtil.putF "Stopping" self "focusGained")
      (when (is-not self.runnableInterface None)
        (self.runnableInterface.setRunning False)))
    None)
  (defn formFocusLost [self #^ FocusEvent evt]
    None)
  (defn formFocusGained [self #^ FocusEvent evt]
    None)
  (defn inputAutomationModuleJListValueChanged [self #^ ListSelectionEvent evt]
    (try
      (setv gameAutomationRobotModuleNameString (self.inputAutomationModuleJList.getSelectedValue))
      (if (is-not gameAutomationRobotModuleNameString None)
        (do
          (setv self.inputAutomationModuleInterface (self.inputAutomationModuleFactory.getInstance gameAutomationRobotModuleNameString))
          (. (self.getAutomationModuleConfigurationJPanel) (removeAll))
          (setv layout (. (self.getAutomationModuleConfigurationJPanel) (getLayout)))
          (layout.setHorizontalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 395 32767) (addComponent (self.inputAutomationModuleInterface.getConfigurationJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)))
          (layout.setVerticalGroup (. (layout.createParallelGroup GroupLayout.Alignment.LEADING) (addGap 0 256 32767) (addComponent (self.inputAutomationModuleInterface.getConfigurationJPanel) GroupLayout.PREFERRED_SIZE GroupLayout.DEFAULT_SIZE GroupLayout.PREFERRED_SIZE)))
          (self.gameRobotJTabbedPane.setEnabledAt 1 True)
          (self.logUtil.putF (+ "Setting Module: " (if (is-not gameAutomationRobotModuleNameString None) gameAutomationRobotModuleNameString "null") " and Configuration JPanel") self "gameAutomationRobotModuleJListValueChanged"))
        (do
          (self.logUtil.putF "Module name was null" self "gameAutomationRobotModuleJListValueChanged")
          (self.gameRobotJTabbedPane.setEnabledAt 1 False)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "gameAutomationRobotModuleJListValueChanged" e)))
    None)
  (defn stopJMenuItemActionPerformed [self #^ ActionEvent evt]
    (if (is-not self.runnableInterface None)
      (self.runnableInterface.setRunning False)
      (do
        (self.noModuleSelectedJDialog.setVisible True)
        (self.noModuleSelectedJDialog.setLocationRelativeTo self)))
    None)
  (defn startJMenuItemActionPerformed [self #^ ActionEvent evt]
    (try
      (self.logUtil.putF "Starting" self "startJMenuItemActionPerformed")
      (if (is-not self.inputAutomationModuleInterface None)
        (do
          (setv self.runnableInterface (self.inputAutomationModuleInterface.getInstance))
          (if (is-not self.runnableInterface None)
            (do
              (setv self.thread (JavaThread :target self.runnableInterface.run))
              (self.thread.setPriority (+ 1 1))
              (self.thread.start))
            (do
              (self.logUtil.putF "Runnnable was null" self "startJMenuItemActionPerformed")
              (self.noModuleSelectedJDialog.setVisible True)
              (self.noModuleSelectedJDialog.setLocationRelativeTo self))))
        (do
          (self.logUtil.putF "InputAutomationModuleInterface was null" self "startJMenuItemActionPerformed")
          (self.noModuleSelectedJDialog.setVisible True)
          (self.noModuleSelectedJDialog.setLocationRelativeTo self)))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "startJMenuItemActionPerformed" e)))
    None)
  (defn [staticmethod] getInstance []
    (return InputAutomationJFrame.INPUTAUTOMATION_JFRAME))
  (defn [staticmethod] destroy []
    (InputAutomationJFrame.INPUTAUTOMATION_JFRAME.setVisible False)
    None)
  (defn [staticmethod] create [#^ InputAutomationBundleActivatorListenerInterface inputAutomationBundleActivatorListenerInterface]
    (import org.allbinary.thread.ARunnable [ARunnable])
    (import bundle.input.automation.InputAutomationBundleActivatorListenerInterface [InputAutomationBundleActivatorListenerInterface])
    (import org.allbinary.globals.AppUrlGlobals [AppUrlGlobals])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.system.loader.WebappClassLoaderInfo [WebappClassLoaderInfo])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (LogConfigTypeFactory.getInstance)
    (setv appUrlGlobals (AppUrlGlobals))
    (appUrlGlobals.setWebappPath "G:/mnt/bc/mydev/work_automation/automation/run/")
    (URLGLOBALS.init appUrlGlobals)
    (WebappClassLoaderInfo.setLoader (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (getSystemClassLoader)))
    (defclass _JavaListenerN76836 [ARunnable]
      (defn run [self]
        (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
        (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
        (import org.allbinary.string.CommonStrings [CommonStrings])
        (setv logUtil (LogUtil.getInstance))
        (setv commonStrings (CommonStrings.getInstance))
        (try
          (logUtil.putF "Running" self commonStrings.RUN)
          (setv InputAutomationJFrame.INPUTAUTOMATION_JFRAME (InputAutomationJFrame))
          (. (InputRobotFactory.getInstance) (addListener (InputAutomationJFrame.getInstance)))
          (when (is-not inputAutomationBundleActivatorListenerInterface None)
            (inputAutomationBundleActivatorListenerInterface.registerAsService)
            (inputAutomationBundleActivatorListenerInterface.useServices))
          (InputAutomationJFrame.INPUTAUTOMATION_JFRAME.setVisible True)
          (except [e Exception]
            (logUtil.put commonStrings.EXCEPTION self commonStrings.RUN e)))
        None))
    (EventQueue.invokeLater (_JavaListenerN76836))
    None)
  (defn [staticmethod] main [#^ (get list str) args]
    (InputAutomationJFrame.create None)
    None)
  (defn getAutomationModuleConfigurationJPanel [self]
    (return self.automationModuleConfigurationJPanel))
  (defn setAutomationModuleConfigurationJPanel [self #^ JPanel automationModuleConfigurationJPanel]
    (setv self.automationModuleConfigurationJPanel automationModuleConfigurationJPanel)
    None)
  (defn onAdd_j1_1 [self #^ InputAutomationRobotChangeEvent inputAutomationRobotChangeEvent]
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (import org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent [InputAutomationRobotChangeEvent])
    (try
      (self.logUtil.putF self.commonStrings.START self "onAdd")
      (. (InputRobotFactory.getInstance) (add (. (inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper) (getInputRobotInterface))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onAdd" e)))
    None)
  (defn onRemove_j1_1 [self #^ InputAutomationRobotChangeEvent inputAutomationRobotChangeEvent]
    (import org.allbinary.input.automation.robot.InputRobotFactory [InputRobotFactory])
    (import org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent [InputAutomationRobotChangeEvent])
    (try
      (self.logUtil.putF self.commonStrings.START self "onRemove")
      (. (InputRobotFactory.getInstance) (add (. (inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper) (getInputRobotInterface))))
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onRemove" e)))
    None)
  (defn onAdd_j1_2 [self #^ InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent]
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent [InputAutomationConfigurationModuleChangeEvent])
    (try
      (self.logUtil.putF self.commonStrings.START self "onAdd")
      (self.inputAutomationModuleConfigurations.add (inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration))
      (self.init)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onAdd" e)))
    None)
  (defn onAdd [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "InputAutomationRobotChangeEvent")))))
      (return ((. (get __class__.__dict__ "onAdd_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "onAdd_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "onAdd_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (onAdd #* args))))
  (defn onRemove_j1_2 [self #^ InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationChangeEvent]
    (import java.util.List [List])
    (import org.allbinary.input.automation.configuration.InputAutomationConfiguration [InputAutomationConfiguration])
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory [InputAutomationConfigurationFactory])
    (import org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent [InputAutomationConfigurationModuleChangeEvent])
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration [InputAutomationModuleConfiguration])
    (import org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations [InputAutomationModuleConfigurations])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (self.logUtil.putF self.commonStrings.START self "onRemove")
      (setv inputAutomationConfiguration (. (InputAutomationConfigurationFactory.getInstance) inputAutomationConfiguration))
      (setv inputAutomationModuleConfigurationList (inputAutomationConfiguration.getInputAutomationModuleConfigurationList))
      (when (is inputAutomationModuleConfigurationList None)
        (setv logUtil (LogUtil.getInstance))
        (setv commonStrings (CommonStrings.getInstance))
        (logUtil.putF (+ "inputAutomationModuleConfigurationList: " (java_str inputAutomationModuleConfigurationList)) self commonStrings.INIT)
        (raise (Exception)))
      (setv inputAutomationModuleConfigurations (InputAutomationModuleConfigurations (inputAutomationConfiguration.getInputAutomationModuleConfigurationList)))
      (inputAutomationModuleConfigurations.remove (inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration))
      (self.init)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self "onRemove" e)))
    None)
  (defn onRemove [self #* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "InputAutomationRobotChangeEvent")))))
      (return ((. (get __class__.__dict__ "onRemove_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "onRemove_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "onRemove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (onRemove #* args)))))

; from org.allbinary.thread.ARunnable import ARunnable
; from java.net.URI import URI
; from java.net.URL import URL
; from java.awt.Desktop import Desktop
; from java.util.List import List
; from javax.swing.ImageIcon import ImageIcon
; from javax.swing.JDialog import JDialog
; from javax.help.HelpSet import HelpSet
; from javax.help.event.HelpSetEvent import HelpSetEvent
; from bundle.input.automation.InputAutomationBundleActivatorListenerInterface import InputAutomationBundleActivatorListenerInterface
; from org.allbinary.globals.AppUrlGlobals import AppUrlGlobals
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.gui.dialog.BasicTextJDialog import BasicTextJDialog
; from org.allbinary.gui.swing.workers.JListSwingWorker import JListSwingWorker
; from org.allbinary.input.automation.configuration.InputAutomationConfiguration import InputAutomationConfiguration
; from org.allbinary.input.automation.configuration.InputAutomationConfigurationFactory import InputAutomationConfigurationFactory
; from org.allbinary.input.automation.configuration.InputAutomationConfigurationModuleChangeEvent import InputAutomationConfigurationModuleChangeEvent
; from org.allbinary.input.automation.module.InputAutomationModuleFactoryFactory import InputAutomationModuleFactoryFactory
; from org.allbinary.input.automation.module.InputAutomationModuleFactoryInterface import InputAutomationModuleFactoryInterface
; from org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration import InputAutomationModuleConfiguration
; from org.allbinary.input.automation.module.configuration.InputAutomationModuleConfigurations import InputAutomationModuleConfigurations
; from org.allbinary.input.automation.osgi.DesktopBundle import DesktopBundle
; from org.allbinary.input.automation.robot.InputRobotFactory import InputRobotFactory
; from org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent import InputAutomationRobotChangeEvent
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.java.help.JavaHelpUtil import JavaHelpUtil
; from org.allbinary.logic.system.loader.WebappClassLoaderInfo import WebappClassLoaderInfo
; from org.allbinary.logic.system.security.licensing.InputAutomationClientInformationFactory import InputAutomationClientInformationFactory
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.RunnableInterface import RunnableInterface
; from java.awt.Dimension import Dimension
; from java.awt.EventQueue import EventQueue
; from java.awt.event.ActionEvent import ActionEvent
; from java.awt.event.ActionListener import ActionListener
; from java.awt.event.FocusAdapter import FocusAdapter
; from java.awt.event.FocusEvent import FocusEvent
; from java.awt.event.WindowEvent import WindowEvent
; from java.awt.event.WindowFocusListener import WindowFocusListener
; from javax.swing.GroupLayout import GroupLayout
; from javax.swing.JCheckBoxMenuItem import JCheckBoxMenuItem
; from javax.swing.JLabel import JLabel
; from javax.swing.JList import JList
; from javax.swing.JMenu import JMenu
; from javax.swing.JMenuBar import JMenuBar
; from javax.swing.JMenuItem import JMenuItem
; from javax.swing.JPanel import JPanel
; from javax.swing.JScrollPane import JScrollPane
; from javax.swing.JTabbedPane import JTabbedPane
; from javax.swing.WindowConstants import WindowConstants
; from javax.swing.event.ListSelectionEvent import ListSelectionEvent
; from javax.swing.event.ListSelectionListener import ListSelectionListener
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.awt.Desktop [Desktop])
(import java.net.URI [URI])

