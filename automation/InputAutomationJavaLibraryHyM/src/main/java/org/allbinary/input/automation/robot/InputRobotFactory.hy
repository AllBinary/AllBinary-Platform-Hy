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
; package org.allbinary.input.automation.robot
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InputRobotFactory []
  (setv #^ InputRobotFactory inputRobotFactory None)
  (defn _init_fields [self]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.hashtable (. (StdUtil.getInstance) (createHashtable)))
    (when (not-in "helpSetListenerInterface" (vars self))
      (setv self.helpSetListenerInterface None))
    None)
  (defn [staticmethod] getInstance []
    (return InputRobotFactory.inputRobotFactory))
  (defn __init__ [self]
    (import org.allbinary.input.automation.robot.InputRobot [InputRobot])
    (__class__._init_fields self)
    (try
      (setv graphenv (GraphicsEnvironment.getLocalGraphicsEnvironment))
      (setv screens (graphenv.getScreenDevices))
      (setv inputRobotInterface None)
      (for [i (range 0 (len screens))]
        (setv inputRobotInterface (InputRobot (get screens i)))
        (self.logUtil.putF (+ "Adding Robot: " (if (is-not (setx _js (inputRobotInterface.getName)) None) _js "null")) self "getRobots")
        (. (self.get) (put (inputRobotInterface.getName) inputRobotInterface)))
      (self.logUtil.putF (+ "Number Of Robots: " (str (self.hashtable.size))) self "getRobots")
      (except [e Exception]
        (self.logUtil.putF self.commonStrings.EXCEPTION self self.commonStrings.CONSTRUCTOR)))
    None)
  (defn addListener [self #^ HelpSetListener helpSetListenerInterface]
    (setv self.helpSetListenerInterface helpSetListenerInterface)
    None)
  (defn add [self #^ InputRobotInterface inputRobotInterface]
    (import org.allbinary.logic.java.help.JavaHelpSetNotifier [JavaHelpSetNotifier])
    (self.logUtil.putF (+ "Adding InputRobotInterface: " (if (is-not (setx _js (inputRobotInterface.getName)) None) _js "null")) self "add")
    (. (self.get) (put (inputRobotInterface.getName) inputRobotInterface))
    (setv helpSet (inputRobotInterface.getHelpSet))
    (if (is-not self.helpSetListenerInterface None)
      (if (is-not helpSet None)
        (when (not (JavaHelpSetNotifier.isNotified helpSet))
          (setv helpSetEvent (HelpSetEvent self helpSet HelpSetEvent.HELPSET_ADDED))
          (self.helpSetListenerInterface.helpSetAdded helpSetEvent))
        (self.logUtil.putF (+ "Null HelpSet For: " (if (is-not (setx _js (inputRobotInterface.getName)) None) _js "null")) self "add"))
      (self.logUtil.putF "No HelpSet Listener" self "add"))
    None)
  (defn loadLibraries_j0 [self]
    (import java.util.Set [Set])
    (setv set (. (self.get) (keySet)))
    (self.logUtil.putF "Loading Libraries" self "loadLibraries")
    (setv nameArray (set.toArray))
    (setv size (len nameArray))
    (for [index (range 0 size)]
      (setv inputRobotInterface (. (InputRobotFactory.getInstance) (get (get nameArray index))))
      (InputRobotFactory.loadLibrary inputRobotInterface))
    None)
  (defn [staticmethod] loadLibraries_j1 [#^ Collection collection]
    (import java.util.Collection [Collection])
    (import java.util.Iterator [Iterator])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv logUtil (LogUtil.getInstance))
    (logUtil.putF "Loading Libraries" "InputRobotFactory" "loadLibraries")
    (setv iterator (collection.iterator))
    (while (java_predicate iterator "hasNext")
      (InputRobotFactory.loadLibrary (iterator.next)))
    None)
  (defn loadLibraries [self #* args]
    (setv implementation (__class__.__dict__.get (+ "loadLibraries_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (loadLibraries #* args))))
  (defn [staticmethod] loadLibrary [#^ InputRobotInterface inputRobotInterface]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.java.anyType.InterfaceUtil [InterfaceUtil])
    (import org.allbinary.logic.system.loader.SecuredNativeLibraryInterface [SecuredNativeLibraryInterface])
    (setv logUtil (LogUtil.getInstance))
    (when (InterfaceUtil.isImplemented SecuredNativeLibraryInterface inputRobotInterface)
      (logUtil.putF (+ "Loading Library: " (if (is-not (setx _js (inputRobotInterface.getName)) None) _js "null")) "InputRobotFactory" "loadLibraries")
      (setv securedNativeLibraryInterface inputRobotInterface)
      (securedNativeLibraryInterface.load))
    None)
  (defn unloadLibraries [self]
    (import java.util.Set [Set])
    (import org.allbinary.logic.java.anyType.InterfaceUtil [InterfaceUtil])
    (import org.allbinary.logic.system.loader.SecuredNativeLibraryInterface [SecuredNativeLibraryInterface])
    (self.logUtil.putF "Unloading Libraries" self "unloadLibraries")
    (setv set (. (self.get) (keySet)))
    (setv inputRobotInterface None)
    (setv inputRobotArray (set.toArray))
    (setv size (len inputRobotArray))
    (for [index (range 0 size)]
      (setv inputRobotInterface (self.get (get inputRobotArray index)))
      (when (InterfaceUtil.isImplemented SecuredNativeLibraryInterface inputRobotInterface)
        (self.logUtil.putF (+ "Unloading Library: " (if (is-not (setx _js (inputRobotInterface.getName)) None) _js "null")) self "unloadLibraries")
        (setv securedNativeLibraryInterface inputRobotInterface)
        (securedNativeLibraryInterface.unload)))
    None)
  (defn get_j0 [self]
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return self.hashtable))
  (defn get_j1 [self #^ str name]
    (self.logUtil.putF (+ "Getting Robot: " (if (is-not name None) name "null")) self "getRobots")
    (return (self.hashtable.get name)))
  (defn get [self #* args]
    (setv implementation (__class__.__dict__.get (+ "get_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (get #* args)))))

; from java.awt.GraphicsDevice import GraphicsDevice
; from java.awt.GraphicsEnvironment import GraphicsEnvironment
; from java.util.Collection import Collection
; from java.util.Iterator import Iterator
; from java.util.Set import Set
; from javax.help.HelpSet import HelpSet
; from javax.help.event.HelpSetEvent import HelpSetEvent
; from javax.help.event.HelpSetListener import HelpSetListener
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.java.help.JavaHelpSetNotifier import JavaHelpSetNotifier
; from org.allbinary.logic.java.anyType.InterfaceUtil import InterfaceUtil
; from org.allbinary.logic.system.loader.SecuredNativeLibraryInterface import SecuredNativeLibraryInterface
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
(defn _InputRobotFactory_inputRobotFactory []
  (return (InputRobotFactory)))

(lazy_static InputRobotFactory "inputRobotFactory" _InputRobotFactory_inputRobotFactory)

