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
; package org.allbinary
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass AllBinaryAndroidGameInitializationUtil []
  (defn [staticmethod] init []
    (import org.allbinary.AndroidResources [AndroidResources])
    (import org.allbinary.business.init.LicenseInitInfoUtil [LicenseInitInfoUtil])
    (import org.allbinary.data.resource.ResourceUtil [ResourceUtil])
    (import org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil [PartnerIdentifierFileUtil])
    (setv resourceUtil (ResourceUtil.getInstance))
    (setv androidResources (AndroidResources.getInstance))
    (setv licenseInitInfoUtil (LicenseInitInfoUtil.getInstance))
    (resourceUtil.addResource licenseInitInfoUtil.INITFILENAME (int androidResources.raw.licenseinitdata))
    (resourceUtil.addResource (. (PartnerIdentifierFileUtil.getInstance) FILE_NAME) (int androidResources.raw.partner))
    (resourceUtil.addResource licenseInitInfoUtil.ABOUT (int androidResources.raw.about))
    None))

; from org.allbinary.business.init.LicenseInitInfoUtil import LicenseInitInfoUtil
; from org.allbinary.data.resource.ResourceUtil import ResourceUtil
; from org.allbinary.logic.system.security.licensing.PartnerIdentifierFileUtil import PartnerIdentifierFileUtil

