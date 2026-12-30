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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PCComponentFactory []
  (setv #^ PCComponentFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.system.hardware.components.ComponentFactory [ComponentFactory])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.componentFactory (ComponentFactory.getInstance))
    None)
  (defn [staticmethod] getInstance_j0 []
    (return PCComponentFactory.instance))
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn getInstance_j2 [self #^ str component #^ str componentData]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface [HardwareComponentInterface])
    (import org.allbinary.logic.system.hardware.components.linux.Bridge [Bridge])
    (import org.allbinary.logic.system.hardware.components.linux.Ethernet [Ethernet])
    (import org.allbinary.logic.system.hardware.components.linux.HardDriveController [HardDriveController])
    (import org.allbinary.logic.system.hardware.components.linux.Media [Media])
    (import org.allbinary.logic.system.hardware.components.linux.PCI [PCI])
    (import org.allbinary.logic.system.hardware.components.linux.Unknown [Unknown])
    (import org.allbinary.logic.system.hardware.components.linux.Usb [Usb])
    (import org.allbinary.logic.system.hardware.components.linux.Video [Video])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (when (is-not component None)
        (cond
          (= (java_compare_to component (str self.componentFactory.ETHERNET)) 0)
            (return (Ethernet componentData))
          (= (java_compare_to component (str self.componentFactory.BRIDGE)) 0)
            (return (Bridge componentData))
          (= (java_compare_to component (str self.componentFactory.IDE)) 0)
            (return (HardDriveController componentData))
          (= (java_compare_to component (str self.componentFactory.MULTIMEDIA)) 0)
            (return (Media componentData))
          (= (java_compare_to component (str self.componentFactory.SCSI)) 0)
            (return (HardDriveController componentData))
          (= (java_compare_to component (str self.componentFactory.USB)) 0)
            (return (Usb componentData))
          (= (java_compare_to component (str self.componentFactory.VGA)) 0)
            (return (Video componentData))
          (= (java_compare_to component (str self.componentFactory.PCI)) 0)
            (return (PCI componentData))))
      (return (Unknown componentData))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) FACTORYERROR))
          (self.logUtil.put commonStrings.EXCEPTION self commonStrings.GET_INSTANCE e))
        (return (Unknown commonStrings.EXCEPTION))))
    None)
  (defn getInstance [[self None] #* args]
    (when (and (is self None) (not args))
      (return (__class__.getInstance_j0)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args))))
  (defn getComponentType [self #^ str component]
    (import org.allbinary.logic.system.hardware.components.linux.PCI [PCI])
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
      (= (java_compare_to component (str self.componentFactory.PCI)) 0)
        (return (str self.componentFactory.PCI)))
    (return (str self.componentFactory.UNKNOWN))))

; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.system.hardware.components.ComponentFactory import ComponentFactory
; from org.allbinary.logic.system.hardware.components.interfaces.HardwareComponentInterface import HardwareComponentInterface
; from org.allbinary.logic.system.hardware.components.linux.Bridge import Bridge
; from org.allbinary.logic.system.hardware.components.linux.Ethernet import Ethernet
; from org.allbinary.logic.system.hardware.components.linux.HardDriveController import HardDriveController
; from org.allbinary.logic.system.hardware.components.linux.Media import Media
; from org.allbinary.logic.system.hardware.components.linux.PCI import PCI
; from org.allbinary.logic.system.hardware.components.linux.Unknown import Unknown
; from org.allbinary.logic.system.hardware.components.linux.Usb import Usb
; from org.allbinary.logic.system.hardware.components.linux.Video import Video
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _PCComponentFactory_instance []
  (return (PCComponentFactory)))

(lazy_static PCComponentFactory "instance" _PCComponentFactory_instance)

