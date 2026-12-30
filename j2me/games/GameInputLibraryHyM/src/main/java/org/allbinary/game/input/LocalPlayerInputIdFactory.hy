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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LocalPlayerInputIdFactory []
  (setv #^ LocalPlayerInputIdFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.MAX_NUMBER_OF_PLAYERS 6)
    (setv self.MAX_FAST_DEVICEID 65)
    (setv self.deviceIdToplayerId (* [0] self.MAX_FAST_DEVICEID))
    (setv self.playerIdToDeviceId (* [0] self.MAX_NUMBER_OF_PLAYERS))
    (setv self.playersInPlay (* [False] self.MAX_NUMBER_OF_PLAYERS))
    (setv self.totalDevicesMapped 0)
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    (for [index (range (if (and (<= (setx _jw (- (len self.deviceIdToplayerId) 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (setv (get self.deviceIdToplayerId index) (- 1)))
    None)
  (defn [staticmethod] getInstance []
    (return LocalPlayerInputIdFactory.instance))
  (defn getDeviceId [self #^ int playerInputId]
    (return (get self.playerIdToDeviceId playerInputId)))
  (defn getPlayerForDevice [self #^ int deviceId]
    (import org.allbinary.game.input.analog.AnalogLocationInputFactory [AnalogLocationInputFactory])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv index 0)
    (if (< deviceId self.MAX_FAST_DEVICEID)
      (do
        (setv playerInputId (get self.deviceIdToplayerId deviceId))
        (when (!= playerInputId (- 1))
          (return playerInputId)))
      (for [index (range (if (and (<= (setx _jw (- self.totalDevicesMapped 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
        (when (= (get self.playerIdToDeviceId index) deviceId)
          (return index))))
    (setv index self.totalDevicesMapped)
    (if (< deviceId self.MAX_FAST_DEVICEID)
      (setv (get self.deviceIdToplayerId deviceId) index)
      (self.logUtil.putF (str (. (StringMaker) (append "Added DeviceId: ") (appendint deviceId) (append " beyond fast Id list"))) self "getPlayerForDevice"))
    (setv (get self.playerIdToDeviceId index) deviceId)
    (. (AnalogLocationInputFactory.getInstance) (addPlayer self.totalDevicesMapped))
    (setv self.totalDevicesMapped (if (!= self.totalDevicesMapped 2147483647) (+ self.totalDevicesMapped 1) (- 2147483648)))
    (self.logUtil.putF (str (. (StringMaker) (append "Added DeviceId: ") (appendint deviceId) (append " at: ") (appendint index) (append " Total: ") (appendint self.totalDevicesMapped))) self "getPlayerForDevice")
    (return index))
  (defn getTotalDevicesInPlay [self]
    (setv total 0)
    (for [index (range (if (and (<= (setx _jw (- self.totalDevicesMapped 1)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)) (- 0 1) (- 1))]
      (when (= (get self.playersInPlay index) True)
        (setv total (if (!= total 2147483647) (+ total 1) (- 2147483648)))))
    (return total))
  (defn isPlayerInPlay [self #^ int playerInputId]
    (return (get self.playersInPlay playerInputId)))
  (defn setPlayerInPlay [self #^ int playerInputId]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append "Setting PlayerInPlay with playerInputId: ") (appendint playerInputId))) self "setPlayerInPlay")
    (setv (get self.playersInPlay playerInputId) True)
    None)
  (defn setPlayerOutOfPlay [self #^ int playerInputId]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (self.logUtil.putF (str (. (StringMaker) (append "Setting PlayerOutOfPlay with playerInputId: ") (appendint playerInputId))) self "setPlayerOutOfPlay")
    (setv (get self.playersInPlay playerInputId) False)
    None)
  (defn getPlayersInPlay [self]
    (return self.playersInPlay)))

; from org.allbinary.game.input.analog.AnalogLocationInputFactory import AnalogLocationInputFactory
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
(defn _LocalPlayerInputIdFactory_instance []
  (return (LocalPlayerInputIdFactory)))

(lazy_static LocalPlayerInputIdFactory "instance" _LocalPlayerInputIdFactory_instance)

