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
; package org.allbinary.game.layer.identification
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.layer.event.LayerManagerEventListener [LayerManagerEventListener])
(defclass [java_inherited_overloads] GroupLayerManagerListener [LayerManagerEventListener]
  (setv #^ GroupLayerManagerListener SINGLETON None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "list_" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.list_ (BasicArrayListD))
    None)
  (defn [staticmethod] getInstance []
    (return GroupLayerManagerListener.SINGLETON))
  (defn __init__ [self]
    (__class__._java_defaults self)
    (import org.allbinary.layer.event.LayerManagerEventHandler [LayerManagerEventHandler])
    (. (super) (__init__))
    (__class__._init_fields self)
    (. (LayerManagerEventHandler.getInstance) (addListener self))
    None)
  (defn clear [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv groupList None)
    (setv size (self.list_.size))
    (for [index (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv groupList (get self.list_.objectArray index))
      (groupList.clear))
    None)
  (defn getGroupSizeFromInterface [self #^ GroupInterfaceCompositeInterface groupInterfaceCompositeInterface]
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.game.identification.GroupInterfaceCompositeInterface [GroupInterfaceCompositeInterface])
    (setv groupInterfaceArray (groupInterfaceCompositeInterface.getGroupInterface))
    (return (self.getGroupSize (get groupInterfaceArray 0))))
  (defn getGroupSize [self #^ Group groupInterface]
    (import org.allbinary.game.identification.Group [Group])
    (setv id (int (groupInterface.getGroupId)))
    (return (self.getGroupSizeById id)))
  (defn getList [self #^ Group groupInterface]
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv id (int (groupInterface.getGroupId)))
    (return (self.getListById id)))
  (defn getListById [self #^ int groupId]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv groupList (get self.list_.objectArray groupId))
    (return groupList))
  (defn getGroupSizeById [self #^ int groupId]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv groupList (get self.list_.objectArray groupId))
    (setv size (groupList.size))
    (return size))
  (defn areAllOtherGroupsEmpty [self #^ Group groupInterface]
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv id (int (groupInterface.getGroupId)))
    (setv size (self.list_.size))
    (for [index (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when (!= id index)
        (setv groupSize (self.getGroupSizeById index))
        (when (!= groupSize 0)
          (self.logUtil.putF (str (. (StringMaker) (append "Group Size: ") (appendint groupSize))) self "areAllOtherGroupsEmpty")
          (return False))))
    (return True))
  (defn isIdInList [self #^ int id #^ BasicArrayList excludeGroupList]
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (excludeGroupList.size))
    (setv groupInterfaceArray None)
    (setv groupInterface None)
    (setv groupId 0)
    (for [index (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv groupInterfaceArray (get excludeGroupList.objectArray index))
      (setv size2 (len groupInterfaceArray))
      (for [index2 (range 0 size2)]
        (setv groupInterface (get groupInterfaceArray index2))
        (setv groupId (int (groupInterface.getGroupId)))
        (when (= groupId id)
          (return True))))
    (return False))
  (defn areAllOtherGroupsLessThan [self #^ BasicArrayList excludeGroupList #^ int maxSize]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (self.list_.size))
    (for [index (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when (not (self.isIdInList index excludeGroupList))
        (setv groupSize (self.getGroupSizeById index))
        (when (>= groupSize maxSize)
          (return False))))
    (return True))
  (defn init [self #^ int total]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (while (<= (self.list_.size) (if (and (<= (setx _jw (+ total 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
      (self.list_.add (BasicArrayListD)))
    None)
  (defn onEvent [self #^ AllBinaryEventObject eventObject]
    (import org.allbinary.logic.communication.log.ForcedLogUtil [ForcedLogUtil])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (import org.allbinary.logic.util.event.EventStrings [EventStrings])
    (ForcedLogUtil.log (. (EventStrings.getInstance) PERFORMANCE_MESSAGE) self)
    None)
  (defn onCreateLayerManagerEvent [self #^ LayerManagerEvent layerManagerEvent]
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.event.LayerManagerEvent [LayerManagerEvent])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv layerInterface (layerManagerEvent.getLayerInterface))
    (setv groupInterfaceArray (layerInterface.getGroupInterface))
    (setv size (len groupInterfaceArray))
    (setv id 0)
    (setv groupList None)
    (for [index (range 0 size)]
      (setv id (int (. (get groupInterfaceArray index) (getGroupId))))
      (setv groupList (get self.list_.objectArray id))
      (when (is groupList None)
        (self.logUtil.putF (str (. (StringMaker) (append "id: ") (appendint id))) self "onCreateLayerManagerEvent"))
      (if (not (groupList.contains layerInterface))
        (groupList.add layerInterface)
        None))
    None)
  (defn onDeleteLayerManagerEvent [self #^ LayerManagerEvent layerManagerEvent]
    (import org.allbinary.game.identification.Group [Group])
    (import org.allbinary.layer.AllBinaryLayer [AllBinaryLayer])
    (import org.allbinary.layer.event.LayerManagerEvent [LayerManagerEvent])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv layerInterface (layerManagerEvent.getLayerInterface))
    (setv groupInterfaceArray (layerInterface.getGroupInterface))
    (setv size (len groupInterfaceArray))
    (setv id 0)
    (setv groupList None)
    (for [index (range 0 size)]
      (setv id (int (. (get groupInterfaceArray index) (getGroupId))))
      (setv groupList (get self.list_.objectArray id))
      (groupList.remove layerInterface))
    None)
  (defn log [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv stringBuffer (StringMaker))
    (setv GROUP "Group: ")
    (setv SPACE (. (CommonSeps.getInstance) SPACE))
    (setv TOTAL_LABEL (. (CommonLabels.getInstance) TOTAL_LABEL))
    (setv size (self.list_.size))
    (for [index (range (if (and (<= (setx _jw (- size 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv groupList (get self.list_.objectArray index))
      (stringBuffer.append GROUP)
      (stringBuffer.appendint index)
      (stringBuffer.append SPACE)
      (stringBuffer.append TOTAL_LABEL)
      (stringBuffer.appendint (groupList.size))
      (stringBuffer.append SPACE))
    (self.logUtil.putF (str stringBuffer) self "log")
    None))

; from org.allbinary.game.identification.Group import Group
; from org.allbinary.game.identification.GroupInterfaceCompositeInterface import GroupInterfaceCompositeInterface
; from org.allbinary.layer.AllBinaryLayer import AllBinaryLayer
; from org.allbinary.layer.event.LayerManagerEvent import LayerManagerEvent
; from org.allbinary.layer.event.LayerManagerEventHandler import LayerManagerEventHandler
; from org.allbinary.logic.communication.log.ForcedLogUtil import ForcedLogUtil
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject
; from org.allbinary.logic.util.event.EventStrings import EventStrings
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
(defn _GroupLayerManagerListener_SINGLETON []
  (return (GroupLayerManagerListener)))

(lazy_static GroupLayerManagerListener "SINGLETON" _GroupLayerManagerListener_SINGLETON)

