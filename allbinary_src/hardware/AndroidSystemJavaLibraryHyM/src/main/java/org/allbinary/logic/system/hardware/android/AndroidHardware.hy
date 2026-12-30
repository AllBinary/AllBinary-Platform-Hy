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
; package org.allbinary.logic.system.hardware.android
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.system.hardware.HardwareInterface [HardwareInterface])
(defclass AndroidHardware [HardwareInterface]
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.componentInterfaceVector (BasicArrayListD))
    (setv self.PROC_BUS_INPUT_DIRECTORY "/proc/bus/input/")
    (setv self.DEVICES (+ (if (is-not self.PROC_BUS_INPUT_DIRECTORY None) self.PROC_BUS_INPUT_DIRECTORY "null") "devices/"))
    (setv self.MINHARDWARE 3)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (self.init self.DEVICES)
    (setv size (self.componentInterfaceVector.size))
    (when (< size self.MINHARDWARE)
      (raise (Exception "Not Enough Data For A Valid License On Linux")))
    None)
  (defn init [self #^ str filePath]
    (import java.io.Closeable [Closeable])
    (import org.allbinary.logic.io.NullCloseable [NullCloseable])
    (setv lineNumberReader NullCloseable.NULL_CLOSEABLE)
    (try
      (setv lineNumberReader (self.get filePath))
      (except [e Exception]
        (self.logUtil.put (+ "Hardware Data: " (if (is-not (setx _js (str self)) None) _js "null")) self self.commonStrings.INIT e)
        (raise e))
      (finally
        (when (is-not lineNumberReader None)
          (lineNumberReader.close))))
    None)
  (defn get [self #^ str filePath]
    (import org.allbinary.logic.system.hardware.components.android.UnknownHardware [UnknownHardware])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.componentInterfaceVector (BasicArrayListD))
    (setv pciFile (FileReader filePath))
    (setv lineNumberReader (LineNumberReader pciFile))
    (self.logUtil.putF "File Found" self self.commonStrings.CONSTRUCTOR)
    (setv nextLine (lineNumberReader.readLine))
    (while (is-not nextLine None)
      (setv nextLine (lineNumberReader.readLine))
      (when (is-not nextLine None)
        (self.componentInterfaceVector.add (UnknownHardware nextLine))))
    (return lineNumberReader))
  (defn getComponent [self #^ int index]
    (import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
    (return (self.componentInterfaceVector.get index)))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuilder (StringMaker))
    (setv size (self.componentInterfaceVector.size))
    (for [index (range 0 size)]
      (setv componentInterface (self.componentInterfaceVector.get index))
      (stringBuilder.append (str componentInterface))
      (stringBuilder.append (. (CommonSeps.getInstance) NEW_LINE)))
    (return (str stringBuilder)))
  (defn __str__ [self]
    (return (self.toString)))
  (defn compareTo [self #^ HardwareInterface hardwareInterface]
    (return True))
  (defn difference [self #^ HardwareInterface hardwareInterface]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (return (. (StdUtil.getInstance) NULL_TABLE))))

; from java.io.Closeable import Closeable
; from java.io.FileReader import FileReader
; from java.io.LineNumberReader import LineNumberReader
; from org.allbinary.logic.io.NullCloseable import NullCloseable
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.hardware.components.android.UnknownHardware import UnknownHardware
; from org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface import HardwareComponentInterface
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.FileReader [FileReader])

