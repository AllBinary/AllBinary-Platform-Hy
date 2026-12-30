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
; package org.allbinary.input.automation.module.osgi
(import __future__ [annotations])
(import java.lang.JavaMonitor [java_monitor java_wait])
(import java.lang.System [System])
(import java.lang.JavaThread [JavaThread])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import os)
(import platform)
(import threading)
(import org.allbinary.thread.RunnableInterface [RunnableInterface])
(defclass InputAutomationNewBundleRunnable [RunnableInterface]
  (setv #^ str FILE "file:")
  (setv #^ str JAR_DIR_PROP "org.knopflerfish.gosg.jars")
  (setv #^ str INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH "ia/auto")
  (setv #^ int MODULES_START_LEVEL 8)
  (setv _lock (threading.RLock))
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.thread.SynchObject [SynchObject])
    (setv self.lockObject (SynchObject))
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "inputAutomationBundleActivator" (vars self))
      (setv self.inputAutomationBundleActivator None))
    (when (not-in "running" (vars self))
      (setv self.running False))
    (when (not-in "fileBasicArrayList" (vars self))
      (setv self.fileBasicArrayList None))
    None)
  (defn __init__ [self #^ InputAutomationBundleActivator inputAutomationBundleActivator]
    (import bundle.input.automation.InputAutomationBundleActivator [InputAutomationBundleActivator])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
    (setv self.inputAutomationBundleActivator inputAutomationBundleActivator)
    (setv self.fileBasicArrayList (BasicArrayListD))
    None)
  (defn setThread [self #^ JavaThread thread]
    None)
  (defn isRunning [self]
    (with [(java_monitor self.lockObject)]
      (return self.running))
    None)
  (defn setRunning [self #^ bool running]
    (with [(java_monitor self.lockObject)]
      (setv self.running running))
    None)
  (defn updateModules [self]
    (import java.net.URL [URL])
    (import org.osgi.framework.Bundle [Bundle])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.logUtil.putF self.commonStrings.START self "updateModules")
    (setv list_ (self.findNewModules))
    (setv size (list_.size))
    (setv bundle None)
    (for [index (range 0 size)]
      (setv bundle (self.install (list_.get index)))
      (when (is-not bundle None)
        (bundle.start InputAutomationNewBundleRunnable.MODULES_START_LEVEL)))
    None)
  (defn getAllJarSymbolicNameHashMap [self]
    (import java.io.File [File])
    (import java.io.FileInputStream [FileInputStream])
    (import java.net.URL [URL])
    (import java.util.HashMap [HashMap])
    (import java.util.jar.JarInputStream [JarInputStream])
    (import java.util.jar.Manifest [Manifest])
    (import org.osgi.framework.Constants [Constants])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.logUtil.putF self.commonStrings.START self "getAllJarSymbolicNameHashMap")
    (setv hashMap (. (StdUtil.getInstance) (createHashMap)))
    (setv jarFileBasicArrayList (self.getJarModuleFileBasicArrayList))
    (self.logUtil.putF (+ "Jar Module Files: " (java_str jarFileBasicArrayList)) self "getAllJarSymbolicNameHashMap")
    (setv size (jarFileBasicArrayList.size))
    (setv file None)
    (for [index (range 0 size)]
      (setv file (jarFileBasicArrayList.get index))
      (when (not (java_predicate file "isDirectory"))
        (setv fileInputStream (FileInputStream file))
        (setv jarInputStream (JarInputStream fileInputStream))
        (setv manifest (jarInputStream.getManifest))
        (if (is manifest None)
          None
          (do
            (setv symbolicName (. (manifest.getMainAttributes) (getValue Constants.BUNDLE_SYMBOLICNAME)))
            (when (is-not symbolicName None)
              (hashMap.put symbolicName (URL (+ (if (is-not InputAutomationNewBundleRunnable.FILE None) InputAutomationNewBundleRunnable.FILE "null") (if (is-not (setx _js (file.getAbsolutePath)) None) _js "null")))))))))
    (return hashMap))
  (defn getJarModuleFileBasicArrayList [self]
    (import java.io.File [File])
    (import org.allbinary.logic.io.file.FileWrapperUtil [FileWrapperUtil])
    (import org.allbinary.logic.io.file.directory.SubDirectory [SubDirectory])
    (import org.allbinary.logic.io.file.filter.BasicFileFilterUtil [BasicFileFilterUtil])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.logUtil.putF self.commonStrings.START self "getJarModuleFileBasicArrayList")
    (setv baseJarPath (System.getProperty InputAutomationNewBundleRunnable.JAR_DIR_PROP))
    (when (baseJarPath.startswith InputAutomationNewBundleRunnable.FILE)
      (setv baseJarPath (java_substring baseJarPath (len InputAutomationNewBundleRunnable.FILE))))
    (setv jarFileFilter (BasicFileFilterUtil.getInstance ".jar"))
    (setv path (+ (if (is-not baseJarPath None) baseJarPath "null") (if (is-not InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH None) InputAutomationNewBundleRunnable.INPUT_AUTMATION_MODULE_BUNDLE_JAR_PATH "null")))
    (self.logUtil.putF (+ "Path: " (if (is-not path None) path "null")) self "getJarModuleFileBasicArrayList")
    (setv file (File path))
    (self.logUtil.putF (+ "File: " (if (is-not (setx _js (file.getAbsolutePath)) None) _js "null") " isDirectory: " (java_str (java_predicate file "isDirectory"))) self "getJarModuleFileBasicArrayList")
    (return (. (SubDirectory.getInstance) (search jarFileFilter (FileWrapperUtil.wrapFile file)))))
  (defn getInstalledJarSymbolicNameBasicArrayList [self]
    (import org.osgi.framework.Bundle [Bundle])
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.InputAutomationBundleActivator [InputAutomationBundleActivator])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (self.logUtil.putF self.commonStrings.START self "getInstalledJarSymbolicNameBasicArrayList")
    (setv vector (BasicArrayListD))
    (setv bundleContext (InputAutomationBundleActivator.getBundleContext))
    (setv bundleArray (bundleContext.getBundles))
    (when (is-not bundleArray None)
      (self.logUtil.putF (+ "bundleArray: " (str (len bundleArray))) self "getInputAutomationModuleServices")
      (for [index (range 0 (len bundleArray))]
        (setv bundle (get bundleArray index))
        (vector.add (bundle.getSymbolicName))))
    (return vector))
  (defn isInstalled [self #^ str symbolicName]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) START)) None) _js "null") (if (is-not symbolicName None) symbolicName "null")) self "isInstalled")
    (setv list_ (self.getInstalledJarSymbolicNameBasicArrayList))
    (setv size (list_.size))
    (setv nextSymbolicName None)
    (for [index (range 0 size)]
      (setv nextSymbolicName (list_.get index))
      (when (= (java_compare_to nextSymbolicName symbolicName) 0)
        (return True)))
    (return False))
  (defn findNewModules [self]
    (import java.util.HashMap [HashMap])
    (import java.util.Set [Set])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (self.logUtil.putF self.commonStrings.START self "findNewModules")
    (setv vector (BasicArrayListD))
    (setv hashMap (self.getAllJarSymbolicNameHashMap))
    (self.logUtil.putF (+ "All: " (java_str hashMap)) self "findNewModules")
    (setv set (hashMap.keySet))
    (setv symbolicNameArray (set.toArray))
    (setv size (len symbolicNameArray))
    (for [index (range 0 size)]
      (setv symbolicName (get symbolicNameArray index))
      (when (not (self.isInstalled symbolicName))
        (vector.add (hashMap.get symbolicName))))
    (return vector))
  (defn install [self #^ URL url]
    (import java.net.URL [URL])
    (import org.osgi.framework.Bundle [Bundle])
    (import org.osgi.framework.BundleContext [BundleContext])
    (import bundle.input.automation.InputAutomationBundleActivator [InputAutomationBundleActivator])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) START)) None) _js "null") (java_str url)) self "install")
    (setv bundleContext (InputAutomationBundleActivator.getBundleContext))
    (return (bundleContext.installBundle (str url))))
  (defn run [self]
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.time.TimeDelayHelper [TimeDelayHelper])
    (try
      (self.logUtil.putF self.commonStrings.START self self.commonStrings.RUN)
      (self.setRunning True)
      (setv timeHelper (TimeDelayHelper 1000))
      (while (java_predicate self "isRunning")
        (timeHelper.setStartTimeTNT)
        (self.logUtil.putF (+ (if (is-not (setx _js (. (CommonLabels.getInstance) ELAPSED)) None) _js "null") (java_str (timeHelper.getElapsedTNT))) self self.commonStrings.RUN)
        (self.updateModules)
        (break))
      (self.logUtil.putF self.commonStrings.END self self.commonStrings.RUN)
      (except [e Exception]
        (self.logUtil.put self.commonStrings.EXCEPTION self self.commonStrings.RUN e)))
    None))

; from java.io.File import File
; from java.io.FileFilter import FileFilter
; from java.io.FileInputStream import FileInputStream
; from java.net.URL import URL
; from java.util.HashMap import HashMap
; from java.util.Set import Set
; from java.util.jar.JarInputStream import JarInputStream
; from java.util.jar.Manifest import Manifest
; from org.osgi.framework.Bundle import Bundle
; from org.osgi.framework.BundleContext import BundleContext
; from org.osgi.framework.Constants import Constants
; from bundle.input.automation.InputAutomationBundleActivator import InputAutomationBundleActivator
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.FileWrapperUtil import FileWrapperUtil
; from org.allbinary.logic.io.file.directory.SubDirectory import SubDirectory
; from org.allbinary.logic.io.file.filter.BasicFileFilterUtil import BasicFileFilterUtil
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.thread.SynchObject import SynchObject
; from org.allbinary.time.TimeDelayHelper import TimeDelayHelper
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

