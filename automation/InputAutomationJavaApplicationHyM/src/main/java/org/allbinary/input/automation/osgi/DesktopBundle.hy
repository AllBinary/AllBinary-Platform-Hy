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
; package org.allbinary.input.automation.osgi
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass DesktopBundle []
  (setv #^ str DESKTOP_SYMBOLIC_NAME "org.knopflerfish.bundle.desktop")
  (defn _init_fields [self]
    (when (not-in "bundle" (vars self))
      (setv self.bundle None))
    None)
  (defn __init__ [self]
    (import org.osgi.framework.Bundle [Bundle])
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.InputAutomationBundleActivator [InputAutomationBundleActivator])
    (import org.allbinary.gui.dialog.BasicTextJDialog [BasicTextJDialog])
    (__class__._init_fields self)
    (setv bundleContext (InputAutomationBundleActivator.getBundleContext))
    (if (is-not bundleContext None)
      (do
        (setv bundleArray (bundleContext.getBundles))
        (for [index (range 0 (len bundleArray))]
          (setv bundle (get bundleArray index))
          (setv symbolicName (bundle.getSymbolicName))
          (when (= (java_compare_to symbolicName DesktopBundle.DESKTOP_SYMBOLIC_NAME) 0)
            (setv self.bundle bundle))))
      (do
        (setv textJDialog (BasicTextJDialog "BundlContext is Null"))
        (textJDialog.setVisible True)))
    None)
  (defn start [self]
    (self.bundle.start)
    None))

; from javax.swing.JDialog import JDialog
; from org.osgi.framework.Bundle import Bundle
; from org.osgi.framework.BundleContext import BundleContext
; from bundle.input.automation.InputAutomationBundleActivator import InputAutomationBundleActivator
; from org.allbinary.gui.dialog.BasicTextJDialog import BasicTextJDialog

