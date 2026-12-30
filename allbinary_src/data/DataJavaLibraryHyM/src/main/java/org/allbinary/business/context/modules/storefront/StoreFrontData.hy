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
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass StoreFrontData []
  (setv #^ StoreFrontData instance None)
  (defn _init_fields [self]
    (setv self.CANCEL "Cancel Store Front")
    (setv self.SELECT "Select Store Front")
    (setv self.INSTALL "Install Store Front")
    (setv self.INSTALL_COMPLETE "Install Store Front Complete")
    (setv self.NAME "STOREFRONT_NAME")
    (setv self.CURRENTHOSTNAME "STOREFRONT_CURRENTHOSTNAME")
    (setv self.CURRENTHOSTNAMEPATH "STOREFRONT_CURRENTHOSTNAMEPATH")
    (setv self.CURRENTHOMEHOSTNAME "STOREFRONT_CURRENTHOMEHOSTNAME")
    (setv self.CURRENTHOMEHOSTNAMEPATH "STOREFRONT_CURRENTHOMEHOSTNAMEPATH")
    (setv self.HOMEHOSTNAME "STOREFRONT_HOMEHOSTNAME")
    (setv self.HOMEHOSTNAMEPATH "STOREFRONT_HOMEHOSTNAMEPATH")
    (setv self.HOSTNAME "STOREFRONT_HOSTNAME")
    (setv self.HOSTNAMEPATH "STOREFRONT_HOSTNAMEPATH")
    (setv self.TESTHOMEHOSTNAME "STOREFRONT_TESTHOMEHOSTNAME")
    (setv self.TESTHOMEHOSTNAMEPATH "STOREFRONT_TESTHOMEHOSTNAMEPATH")
    (setv self.TESTHOSTNAME "STOREFRONT_TESTHOSTNAME")
    (setv self.TESTHOSTNAMEPATH "STOREFRONT_TESTHOSTNAMEPATH")
    (setv self.IMAGEPATH "STOREFRONT_IMAGEPATH")
    (setv self.STATICPATH "STOREFRONT_STATICPATH")
    (setv self.CATEGORYPATH "STOREFRONT_CATEGORYPATH")
    (setv self.INVENTORYCONTROL "STOREFRONT_INVENTORYCONTROL")
    (setv self.CONFIGURATION "STOREFRONT_CONFIGURATION")
    (setv self.SUBSTORES "STOREFRONT_SUBSTORES")
    (setv self.TAGLOCATION "STOREFRONT_TAGLOCATION")
    (setv self.PACKAGELOCATION "STOREFRONT_PACKAGELOCATION")
    (setv self.FTP "STOREFRONT_FTP")
    (setv self.FTPPATH "STOREFRONT_FTPPATH")
    (setv self.FTPUSERNAME "STOREFRONT_FTPUSERNAME")
    (setv self.FTPPASSWORD "STOREFRONT_FTPPASSWORD")
    (setv self.TESTFTP "STOREFRONT_TESTFTP")
    (setv self.TESTFTPPATH "STOREFRONT_TESTFTPPATH")
    (setv self.TESTFTPUSERNAME "STOREFRONT_TESTFTPUSERNAME")
    (setv self.TESTFTPPASSWORD "STOREFRONT_TESTFTPPASSWORD")
    (setv self.SELECTSTORENAME "STOREFRONT_SELECTSTORENAME")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return StoreFrontData.instance)))

(defn _StoreFrontData_instance []
  (return (StoreFrontData)))

(lazy_static StoreFrontData "instance" _StoreFrontData_instance)

