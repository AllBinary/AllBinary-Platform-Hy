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
; package org.allbinary.logic.system.hardware.windows
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import org.allbinary.logic.system.hardware.HardwareInterface [HardwareInterface])
(defclass WindowsHardware [HardwareInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.system.hardware.components.ComponentFactory [ComponentFactory])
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
    (setv self.NAME "Windows Hardware Profile")
    (setv self.MINHARDWARE 0)
    (setv self.componentFactory (ComponentFactory.getInstance))
    None)
  (defn __init__ [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (__class__._init_fields self)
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
      (when (< (self.componentInterfaceVector.size) self.MINHARDWARE)
        (raise (Exception "Not Enough Data For A Valid License On Windows")))
      (except [e Exception]
        (raise e)))
    None)
  (defn getComponentType [self #^ str component]
    (cond
      (>= (component.find (str self.componentFactory.ETHERNET)) 0)
        (return (str self.componentFactory.ETHERNET))
      (>= (component.find (str self.componentFactory.BRIDGE)) 0)
        (return (str self.componentFactory.BRIDGE))
      (>= (component.find (str self.componentFactory.IDE)) 0)
        (return (str self.componentFactory.IDE))
      (>= (component.find (str self.componentFactory.MULTIMEDIA)) 0)
        (return (str self.componentFactory.MULTIMEDIA))
      (>= (component.find (str self.componentFactory.SCSI)) 0)
        (return (str self.componentFactory.SCSI))
      (>= (component.find (str self.componentFactory.USB)) 0)
        (return (str self.componentFactory.USB))
      (>= (component.find (str self.componentFactory.VGA)) 0)
        (return (str self.componentFactory.VGA))
      True
        (return None))
    None)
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
    (return (. (StdUtil.getInstance) NULL_TABLE))))

; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.hardware.components.ComponentFactory import ComponentFactory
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
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.ABHashtable import ABHashtable

