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
(import org.allbinary.logic.system.hardware.HardwareInterface [HardwareInterface])
(defclass LinuxHardware [HardwareInterface]
  (defn __init__ [self]
    None)
  (defn getMultimedia [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.MediaInterface [MediaInterface])
    (raise (RuntimeError)))
  (defn getBridge [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.BridgeInterface [BridgeInterface])
    (raise (RuntimeError)))
  (defn getCpu [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.CpuInterface [CpuInterface])
    (raise (RuntimeError)))
  (defn getEthernet [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.EthernetInterface [EthernetInterface])
    (raise (RuntimeError)))
  (defn getFireWire [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.FireWireInterface [FireWireInterface])
    (raise (RuntimeError)))
  (defn getHardDriveController [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.HardDriveControllerInterface [HardDriveControllerInterface])
    (raise (RuntimeError)))
  (defn getHardDrive [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.HardDriveInterface [HardDriveInterface])
    (raise (RuntimeError)))
  (defn getMachineAccessControlAddress [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.MachineAccessControlAddressInterface [MachineAccessControlAddressInterface])
    (raise (RuntimeError)))
  (defn getMonitor [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.MonitorInterface [MonitorInterface])
    (raise (RuntimeError)))
  (defn getUsb [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.UsbInterface [UsbInterface])
    (raise (RuntimeError)))
  (defn getVideo [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.VideoInterface [VideoInterface])
    (raise (RuntimeError)))
  (defn getComponent [self index]
    (import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
    (raise (RuntimeError)))
  (defn toString [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (return (. (StringUtil.getInstance) EMPTY_STRING)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn compareTo [self hardwareInterface]
    (return True))
  (defn difference [self hardwareInterface]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (. (StdUtil.getInstance) NULL_TABLE)))
  (defn isNextHardware [self nextLine]
    (return False)))

; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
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
; from org.allbinary.util.ABHashtable import ABHashtable

