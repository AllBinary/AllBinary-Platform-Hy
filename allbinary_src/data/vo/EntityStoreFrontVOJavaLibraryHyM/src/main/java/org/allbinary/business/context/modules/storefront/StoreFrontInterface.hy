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
; package org.allbinary.business.context.modules.storefront
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
; Java interface
(defclass [java_inherited_overloads] StoreFrontInterface [TableMappingInterface]
  (defn isNameValid [self]
    (raise (NotImplementedError)))
  (defn isValid [self]
    (raise (NotImplementedError)))
  (defn nameValidationInfo [self]
    (raise (NotImplementedError)))
  (defn validationInfo [self]
    (raise (NotImplementedError)))
  (defn getTestHtmlPath [self]
    (raise (NotImplementedError)))
  (defn getCurrentHostName [self]
    (raise (NotImplementedError)))
  (defn getCurrentHostNamePath [self]
    (raise (NotImplementedError)))
  (defn getCurrentHomeHostName [self]
    (raise (NotImplementedError)))
  (defn getCurrentHomeHostNamePath [self]
    (raise (NotImplementedError)))
  (defn getName [self]
    (raise (NotImplementedError)))
  (defn getBasketName [self]
    (raise (NotImplementedError)))
  (defn getHomeHostName [self]
    (raise (NotImplementedError)))
  (defn getHomeHostNamePath [self]
    (raise (NotImplementedError)))
  (defn getHostName [self]
    (raise (NotImplementedError)))
  (defn getHostNamePath [self]
    (raise (NotImplementedError)))
  (defn getTestHomeHostName [self]
    (raise (NotImplementedError)))
  (defn getTestHomeHostNamePath [self]
    (raise (NotImplementedError)))
  (defn getTestHostName [self]
    (raise (NotImplementedError)))
  (defn getTestHostNamePath [self]
    (raise (NotImplementedError)))
  (defn getStaticPath [self]
    (raise (NotImplementedError)))
  (defn getCategoryPath [self]
    (raise (NotImplementedError)))
  (defn getSubStores [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (raise (NotImplementedError)))
  (defn getTagLocation [self]
    (raise (NotImplementedError)))
  (defn getPackageLocation [self]
    (raise (NotImplementedError)))
  (defn getInventoryControl [self]
    (raise (NotImplementedError)))
  (defn getContextConfigurationInterface [self]
    (import org.allbinary.business.context.configuration.ContextConfigurationInterface [ContextConfigurationInterface])
    (raise (NotImplementedError)))
  (defn setContextConfigurationInterface [self #^ ContextConfigurationInterface contextConfigurationInterface]
    (import org.allbinary.business.context.configuration.ContextConfigurationInterface [ContextConfigurationInterface])
    (raise (NotImplementedError)))
  (defn getFtp [self]
    (raise (NotImplementedError)))
  (defn getFtpPath [self]
    (raise (NotImplementedError)))
  (defn getFtpUserName [self]
    (raise (NotImplementedError)))
  (defn getFtpPassword [self]
    (raise (NotImplementedError)))
  (defn getTestFtp [self]
    (raise (NotImplementedError)))
  (defn getTestFtpPath [self]
    (raise (NotImplementedError)))
  (defn getTestFtpUserName [self]
    (raise (NotImplementedError)))
  (defn getTestFtpPassword [self]
    (raise (NotImplementedError)))
  (defn getTimeCreated [self]
    (raise (NotImplementedError)))
  (defn getLastModified [self]
    (raise (NotImplementedError)))
  (defn setName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setBasketName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setHomeHostName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setHomeHostNamePath [self #^ str value]
    (raise (NotImplementedError)))
  (defn setHostName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setHostNamePath [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTestHomeHostName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTestHomeHostNamePath [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTestHostName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTestHostNamePath [self #^ str value]
    (raise (NotImplementedError)))
  (defn setImagePath [self #^ str value]
    (raise (NotImplementedError)))
  (defn setStaticPath [self #^ str value]
    (raise (NotImplementedError)))
  (defn setCategoryPath [self #^ str value]
    (raise (NotImplementedError)))
  (defn setPackageLocation [self #^ str value]
    (raise (NotImplementedError)))
  (defn setInventoryControl [self #^ str value]
    (raise (NotImplementedError)))
  (defn setFtp [self #^ str value]
    (raise (NotImplementedError)))
  (defn setFtpPath [self #^ str value]
    (raise (NotImplementedError)))
  (defn setFtpUserName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setFtpPassword [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTestFtp [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTestFtpPath [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTestFtpUserName [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTestFtpPassword [self #^ str value]
    (raise (NotImplementedError)))
  (defn setTimeCreated [self #^ str value]
    (raise (NotImplementedError)))
  (defn setLastModified [self #^ str value]
    (raise (NotImplementedError)))
  (defn install [self #^ int current #^ int total]
    (raise (NotImplementedError))))

; from org.allbinary.business.context.configuration.ContextConfigurationInterface import ContextConfigurationInterface
; from org.allbinary.util.BasicArrayList import BasicArrayList

