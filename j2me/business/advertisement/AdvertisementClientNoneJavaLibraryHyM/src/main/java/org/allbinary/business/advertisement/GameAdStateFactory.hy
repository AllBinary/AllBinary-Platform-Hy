; Generated Code Do Not Modify
; package org.allbinary.business.advertisement
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.business.advertisement.GameAdStateFactoryInterface [GameAdStateFactoryInterface])
(defclass GameAdStateFactory [GameAdStateFactoryInterface]
  (setv #^ GameAdStateFactory instance None)
  (defn _init_fields [self]
    (import org.allbinary.game.GameAdState [GameAdState])
    (setv self.gameAdStateArray [(GameAdState (AppNameLicensingAdConfiguration))])
    (setv self.gameAdState (get self.gameAdStateArray 0))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return GameAdStateFactory.instance))
  (defn getCurrentInstance [self]
    (import org.allbinary.game.GameAdState [GameAdState])
    (return self.gameAdState))
  (defn getInstanceForApp [self #^ SoftwareInformation softwareInformation]
    (import org.allbinary.logic.system.SoftwareInformation [SoftwareInformation])
    (setv self.gameAdState (get self.gameAdStateArray 0))
    (return (get self.gameAdStateArray 0)))
  (defn isEnabled [self]
    (return False)))

; from org.allbinary.game.GameAdState import GameAdState
; from org.allbinary.logic.system.SoftwareInformation import SoftwareInformation
(import org.allbinary.business.advertisement.AppNameLicensingAdConfiguration [AppNameLicensingAdConfiguration])
(defn _GameAdStateFactory_instance []
  (return (GameAdStateFactory)))

(lazy_static GameAdStateFactory "instance" _GameAdStateFactory_instance)

