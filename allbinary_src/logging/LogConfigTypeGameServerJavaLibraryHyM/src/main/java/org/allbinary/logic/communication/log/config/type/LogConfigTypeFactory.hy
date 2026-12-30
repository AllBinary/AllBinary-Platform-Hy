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
; package org.allbinary.logic.communication.log.config.type
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass LogConfigTypeFactory []
  (setv #^ LogConfigTypeFactory instance None)
  (defn _init_fields [self]
    (setv self.NO_DESCRIPTION "No Description")
    (setv self.INIT_SERVER (LogConfigType "Init Server" self.NO_DESCRIPTION))
    (setv self.LOBBY_SERVER (LogConfigType "Lobby Server" self.NO_DESCRIPTION))
    (setv self.GAME_SERVER (LogConfigType "Game Server" self.NO_DESCRIPTION))
    (setv self.GAME_SIMULATOR (LogConfigType "Game Simulator" self.NO_DESCRIPTION))
    (setv self.CUSTOM_TYPES (LogConfigType "Custom Types" self.NO_DESCRIPTION))
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (return LogConfigTypeFactory.instance))
  (defn __init__ [self]
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (__class__._init_fields self)
    (LogConfigTypes.LOGGING.add self.INIT_SERVER)
    None))

; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
(import org.allbinary.logic.communication.log.config.type.LogConfigType [LogConfigType])
(defn _LogConfigTypeFactory_instance []
  (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
  (return (LogConfigTypeFactory)))

(lazy_static LogConfigTypeFactory "instance" _LogConfigTypeFactory_instance)

