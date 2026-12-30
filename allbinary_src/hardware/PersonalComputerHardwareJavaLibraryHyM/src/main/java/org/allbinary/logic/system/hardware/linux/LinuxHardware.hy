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
; package org.allbinary.logic.system.hardware.linux
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.logic.system.hardware.HardwareInterface [HardwareInterface])
(defclass LinuxHardware [HardwareInterface]
  (setv #^ str PCIFILE "/proc/pci")
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (when (not-in "componentInterfaceVector" (vars self))
      (setv self.componentInterfaceVector None))
    (when (not-in "videoInterfaceVector" (vars self))
      (setv self.videoInterfaceVector None))
    (when (not-in "hardDriveControllerInterfaceVector" (vars self))
      (setv self.hardDriveControllerInterfaceVector None))
    (when (not-in "cpuInterfaceVector" (vars self))
      (setv self.cpuInterfaceVector None))
    (when (not-in "usbInterfaceVector" (vars self))
      (setv self.usbInterfaceVector None))
    (when (not-in "ethernetInterfaceVector" (vars self))
      (setv self.ethernetInterfaceVector None))
    (when (not-in "multimediaInterfaceVector" (vars self))
      (setv self.multimediaInterfaceVector None))
    (when (not-in "fireWireInterfaceVector" (vars self))
      (setv self.fireWireInterfaceVector None))
    (when (not-in "bridgeInterfaceVector" (vars self))
      (setv self.bridgeInterfaceVector None))
    (when (not-in "hardDriveInterfaceVector" (vars self))
      (setv self.hardDriveInterfaceVector None))
    (when (not-in "macInterfaceVector" (vars self))
      (setv self.macInterfaceVector None))
    (when (not-in "monitorInterfaceVector" (vars self))
      (setv self.monitorInterfaceVector None))
    (setv self.NAME "Linux Hardware Profile")
    (setv self.MINHARDWARE 5)
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 1)
        (__class__._constructor1 self #* args)
      (= (len args) 0)
        (__class__._constructor0 self #* args))
    None)
  (defn _constructor1 [self #^ str path]
    (__class__._init_fields self)
    (self.init path)
    None)
  (defn _constructor0 [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.system.hardware.components.linux.Cpu [Cpu])
    (__class__._init_fields self)
    (self.init LinuxHardware.PCIFILE)
    (when (< (self.componentInterfaceVector.size) self.MINHARDWARE)
      (raise (Exception "Not Enough Data For A Valid License On Linux")))
    (setv cpu (Cpu))
    (when (is-not cpu None)
      (self.cpuInterfaceVector.add cpu)
      (self.componentInterfaceVector.add cpu))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OS))
      (self.logUtil.putF (+ "Hardware Data: " (if (is-not (setx _js (str self)) None) _js "null")) self self.commonStrings.CONSTRUCTOR))
    None)
  (defn init_j1 [self #^ str filePath]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv lineNumberReader None)
    (try
      (self.init lineNumberReader filePath)
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OS))
          (self.logUtil.put (+ "Hardware Data: " (if (is-not (setx _js (str self)) None) _js "null")) self self.commonStrings.CONSTRUCTOR e))
        (raise e)))
    None)
  (defn init_j2 [self #^ LineNumberReader lineNumberReader #^ str filePath]
    (import org.allbinary.logic.system.hardware.linux.PCComponentFactory [PCComponentFactory])
    (import org.allbinary.logic.system.hardware.linux.PCComponentFactory [PCComponentFactory])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FilePathData [FilePathData])
    (import org.allbinary.logic.io.file.directory.SubDirectory [SubDirectory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (try
      (setv self.componentInterfaceVector (BasicArrayListD))
      (setv self.videoInterfaceVector (BasicArrayListD))
      (setv self.hardDriveControllerInterfaceVector (BasicArrayListD))
      (setv self.cpuInterfaceVector (BasicArrayListD))
      (setv self.usbInterfaceVector (BasicArrayListD))
      (setv self.ethernetInterfaceVector (BasicArrayListD))
      (setv self.multimediaInterfaceVector (BasicArrayListD))
      (setv self.fireWireInterfaceVector (BasicArrayListD))
      (setv self.bridgeInterfaceVector (BasicArrayListD))
      (setv self.hardDriveInterfaceVector (BasicArrayListD))
      (setv self.macInterfaceVector (BasicArrayListD))
      (setv self.monitorInterfaceVector (BasicArrayListD))
      (setv pciFile (FileReader filePath))
      (setv lineNumberReader (LineNumberReader pciFile))
      (when (is lineNumberReader None)
        (setv fileVector (. (SubDirectory.getInstance) (search filePath (AbFile.createAbFile (. (FilePathData.getInstance) PATH_START)))))
        (when (not (java_predicate fileVector "isEmpty"))
          (setv file (fileVector.get 0))
          (setv lineNumberReader (LineNumberReader (FileReader (file.getPath)))))
        (when (is lineNumberReader None)
          (raise (Exception "No Linux File Data"))))
      (if (is-not lineNumberReader None)
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OS))
            (self.logUtil.putF "PCI File Found" self self.commonStrings.CONSTRUCTOR))
          (setv nextLine (lineNumberReader.readLine))
          (while (is-not nextLine None)
            (when (self.isNextHardware nextLine)
              (break))
            (setv nextLine (lineNumberReader.readLine)))
          (while (self.isNextHardware nextLine)
            (setv componentData (StringMaker))
            (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OS))
              (self.logUtil.putF (+ "Found Hardware Device: " (str (self.componentInterfaceVector.size))) self self.commonStrings.CONSTRUCTOR))
            (componentData.append nextLine)
            (componentData.append (. (CommonSeps.getInstance) NEW_LINE))
            (setv nextLine (lineNumberReader.readLine))
            (setv componentType (. (PCComponentFactory.getInstance) (getComponentType nextLine)))
            (while True
              (componentData.append nextLine)
              (componentData.append (. (CommonSeps.getInstance) NEW_LINE))
              (setv nextLine (lineNumberReader.readLine))
              (when (or (is nextLine None) (self.isNextHardware nextLine))
                (break)))
            (setv componentInterface (. (PCComponentFactory.getInstance) (getInstance componentType (str componentData))))
            (when (is-not componentInterface None)
              (self.componentInterfaceVector.add componentInterface))))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) OS))
          (self.logUtil.putF "Could not load PCI File" self self.commonStrings.CONSTRUCTOR)))
      (lineNumberReader.close)
      (finally
        (when (is-not lineNumberReader None)
          (lineNumberReader.close))))
    None)
  (defn init [self #* args]
    (setv implementation (__class__.__dict__.get (+ "init_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (init #* args))))
  (defn getMultimedia [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.MediaInterface [MediaInterface])
    (return (self.multimediaInterfaceVector.get index)))
  (defn getBridge [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface [BridgeInterface])
    (return (self.bridgeInterfaceVector.get index)))
  (defn getCpu [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.CpuInterface [CpuInterface])
    (return (self.cpuInterfaceVector.get index)))
  (defn getEthernet [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.EthernetInterface [EthernetInterface])
    (return (self.ethernetInterfaceVector.get index)))
  (defn getFireWire [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.FireWireInterface [FireWireInterface])
    (return (self.fireWireInterfaceVector.get index)))
  (defn getHardDriveController [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface [HardDriveControllerInterface])
    (return (self.hardDriveControllerInterfaceVector.get index)))
  (defn getHardDrive [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.HardDriveInterface [HardDriveInterface])
    (return (self.hardDriveInterfaceVector.get index)))
  (defn getMachineAccessControlAddress [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.MachineAccessControlAddressInterface [MachineAccessControlAddressInterface])
    (return (self.macInterfaceVector.get index)))
  (defn getMonitor [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.MonitorInterface [MonitorInterface])
    (return (self.monitorInterfaceVector.get index)))
  (defn getUsb [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.UsbInterface [UsbInterface])
    (return (self.usbInterfaceVector.get index)))
  (defn getVideo [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.VideoInterface [VideoInterface])
    (return (self.videoInterfaceVector.get index)))
  (defn getComponent [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
    (return (self.componentInterfaceVector.get index)))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv hardwareBuffer (StringMaker))
    (setv size (self.componentInterfaceVector.size))
    (for [index (range 0 size)]
      (setv componentInterface (self.componentInterfaceVector.get index))
      (hardwareBuffer.append "Component ")
      (hardwareBuffer.appendint index)
      (hardwareBuffer.append ": \n")
      (hardwareBuffer.append (str componentInterface))
      (hardwareBuffer.append (. (CommonSeps.getInstance) NEW_LINE)))
    (return (str hardwareBuffer)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn compareTo [self #^ HardwareInterface hardwareInterface]
    (return True))
  (defn difference [self #^ HardwareInterface hardwareInterface]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (. (StdUtil.getInstance) NULL_TABLE)))
  (defn isNextHardware [self #^ str nextLine]
    (when (is-not nextLine None)
      (setv index (nextLine.find "Bus"))
      (when (and (>= index 0) (< index 4))
        (return True)))
    (return False)))

; from java.io.FileReader import FileReader
; from java.io.LineNumberReader import LineNumberReader
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FilePathData import FilePathData
; from org.allbinary.logic.io.file.directory.SubDirectory import SubDirectory
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface import BridgeInterface
; from org.allbinary.logic.system.hardware.components.interfaces.CpuInterface import CpuInterface
; from org.allbinary.logic.system.hardware.components.interfaces.EthernetInterface import EthernetInterface
; from org.allbinary.logic.system.hardware.components.interfaces.FireWireInterface import FireWireInterface
; from org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface import HardDriveControllerInterface
; from org.allbinary.logic.system.hardware.components.interfaces.HardDriveInterface import HardDriveInterface
; from org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface import HardwareComponentInterface
; from org.allbinary.logic.system.hardware.components.interfaces.MachineAccessControlAddressInterface import MachineAccessControlAddressInterface
; from org.allbinary.logic.system.hardware.components.interfaces.MediaInterface import MediaInterface
; from org.allbinary.logic.system.hardware.components.interfaces.MonitorInterface import MonitorInterface
; from org.allbinary.logic.system.hardware.components.interfaces.UsbInterface import UsbInterface
; from org.allbinary.logic.system.hardware.components.interfaces.VideoInterface import VideoInterface
; from org.allbinary.logic.system.hardware.components.linux.Cpu import Cpu
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.FileReader [FileReader])

