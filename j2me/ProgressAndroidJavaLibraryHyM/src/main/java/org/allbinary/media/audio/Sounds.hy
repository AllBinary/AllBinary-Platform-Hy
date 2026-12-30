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
; package org.allbinary.media.audio
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass Sounds []
  (defn _init_fields [self]
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.soundStrings (SoundStrings.getInstance))
    (when (not-in "soundsFactoryInterface" (vars self))
      (setv self.soundsFactoryInterface None))
    None)
  (defn __init__ [self #^ SoundsFactoryInterface soundsFactoryInterface]
    (__class__._init_fields self)
    (setv self.soundsFactoryInterface soundsFactoryInterface)
    None)
  (defn init [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.logic.math.SmallIntegerSingletonFactory [SmallIntegerSingletonFactory])
    (self.logUtil.putF self.commonStrings.START self self.commonStrings.INIT)
    (setv commonLabels (CommonLabels.getInstance))
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (self.soundsFactoryInterface.init)
    (setv soundInterfaceArray (self.soundsFactoryInterface.getSoundInterfaceArray))
    (setv smallIntegerSingletonFactory (SmallIntegerSingletonFactory.getInstance))
    (setv indexInteger None)
    (setv indexString None)
    (setv stringBuffer (StringMaker))
    (for [i (range 0 (len soundInterfaceArray))]
      (setv soundInterfaceCanBeNull (get soundInterfaceArray i))
      (when (is-not soundInterfaceCanBeNull None)
        (setv indexInteger (smallIntegerSingletonFactory.getAt i))
        (setv indexString (str indexInteger))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append commonLabels.INDEX_LABEL)
        (stringBuffer.append indexString)
        (stringBuffer.append self.soundStrings.SOUND)
        (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type soundInterfaceCanBeNull))))
        (self.logUtil.putF (str stringBuffer) self self.commonStrings.INIT)
        (soundInterfaceCanBeNull.init)
        (progressCanvas.addNormalPortion 100 (str (. (StringMaker) (append self.soundStrings.INIT_SOUND) (append indexString))))))
    (self.soundsFactoryInterface.setInitialized True)
    (self.logUtil.putF self.commonStrings.END self self.commonStrings.INIT)
    None)
  (defn stopAll [self]
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (self.logUtil.putF self.commonStrings.START self self.soundStrings.STOP_ALL)
    (setv soundInterfaceArray (self.soundsFactoryInterface.getSoundInterfaceArray))
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (setv player None)
    (for [index (range 0 (len soundInterfaceArray))]
      (when (is-not (get soundInterfaceArray index) None)
        (setv player (. (get soundInterfaceArray index) (getPlayerP)))
        (when (is-not player None)
          (player.stop)
          (progressCanvas.addPortion 100 self.soundStrings.STOPPING_SOUND index))))
    None)
  (defn closeAll [self]
    (import javax.microedition.media.Player [Player])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas [ProgressCanvas])
    (import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory [ProgressCanvasFactory])
    (self.logUtil.putF self.commonStrings.START self self.soundStrings.CLOSE_ALL)
    (setv soundInterfaceArray (self.soundsFactoryInterface.getSoundInterfaceArray))
    (setv progressCanvas (ProgressCanvasFactory.getInstance))
    (setv player None)
    (for [index (range 0 (len soundInterfaceArray))]
      (when (is-not (get soundInterfaceArray index) None)
        (setv player (. (get soundInterfaceArray index) (getPlayerP)))
        (when (is-not player None)
          (player.close)
          (progressCanvas.addPortion 100 self.soundStrings.CLOSING_SOUND index))))
    None))

; from javax.microedition.media.Player import Player
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvas import ProgressCanvas
; from org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory import ProgressCanvasFactory
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.logic.math.SmallIntegerSingletonFactory import SmallIntegerSingletonFactory
(import org.allbinary.media.audio.SoundStrings [SoundStrings])

