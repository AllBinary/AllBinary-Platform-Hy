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
; package org.allbinary.game.layer.resources
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BasicGameResources []
  (setv #^ StringMaker stringBuffer None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.RESOURCE (. (StringUtil.getInstance) EMPTY_STRING))
    (setv self.RESOURCE_DESTROY (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn init [self ROOT SIZE]
    (import org.allbinary.game.configuration.GameConfigurationCentral [GameConfigurationCentral])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (try
      (setv scale (int (. (GameConfigurationCentral.getInstance) SCALE (getValue))))
      (if (and (> scale 1) (< (- scale 1) (len SIZE)))
        (self.append ROOT (get SIZE (- scale 1)))
        (raise (Exception (str (. (StringMaker) (append "Invalid Value: ") (appendint scale))))))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self commonStrings.INIT e)))
    None)
  (defn append [self ROOT sizeString]
    (setv DESTROY "_destroy")
    (setv string (self.getString))
    (BasicGameResources.stringBuffer.delete 0 (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length BasicGameResources.stringBuffer)))
    (BasicGameResources.stringBuffer.append ROOT)
    (BasicGameResources.stringBuffer.append string)
    (BasicGameResources.stringBuffer.append sizeString)
    (setv self.RESOURCE (str BasicGameResources.stringBuffer))
    (BasicGameResources.stringBuffer.delete 0 (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_length"]) (java_length BasicGameResources.stringBuffer)))
    (BasicGameResources.stringBuffer.append ROOT)
    (BasicGameResources.stringBuffer.append DESTROY)
    (BasicGameResources.stringBuffer.append string)
    (BasicGameResources.stringBuffer.append sizeString)
    (setv self.RESOURCE_DESTROY (str BasicGameResources.stringBuffer))
    None)
  (defn getString [self]
    (import org.allbinary.game.layer.resources.GameGraphicsResourceUtil [GameGraphicsResourceUtil])
    (return (. (GameGraphicsResourceUtil.getInstance) (getName)))))

; from org.allbinary.game.configuration.GameConfigurationCentral import GameConfigurationCentral
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _BasicGameResources_stringBuffer []
  (import org.allbinary.logic.string.StringMaker [StringMaker])
  (return (StringMaker)))

(lazy_static BasicGameResources "stringBuffer" _BasicGameResources_stringBuffer)

