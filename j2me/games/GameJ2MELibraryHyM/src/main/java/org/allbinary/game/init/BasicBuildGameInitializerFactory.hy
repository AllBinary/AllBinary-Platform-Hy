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
; package org.allbinary.game.init
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import org.allbinary.game.init.GameInitializationInterfaceFactoryInterface [GameInitializationInterfaceFactoryInterface])
(defclass BasicBuildGameInitializerFactory [GameInitializationInterfaceFactoryInterface]
  (setv #^ BasicBuildGameInitializerFactory NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY None)
  (defn getInstance [self]
    (import org.allbinary.game.init.BaseGameInitialization [BaseGameInitialization])
    (return BaseGameInitialization.NULL_BASE_GAME_INITIALIZATION)))

(defn _BasicBuildGameInitializerFactory_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY []
  (return (BasicBuildGameInitializerFactory)))

(lazy_static BasicBuildGameInitializerFactory "NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY" _BasicBuildGameInitializerFactory_NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY)

