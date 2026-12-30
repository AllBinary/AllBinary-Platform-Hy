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
; package admin.taghelpers
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass InventoryItemViewParentTagHelper []
  (setv #^ InventoryItemViewParentTagHelper instance None)
  (defn [staticmethod] getInstance []
    (return InventoryItemViewParentTagHelper.instance))
  (defn getInventoryItemView [self #^ HelperTag inventoryTag]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
    (import taghelpers.ValidationViewHelper [ValidationViewHelper])
    (import tags.HelperTag [HelperTag])
    (import views.admin.inventory.InventoryItemView [InventoryItemView])
    (if (is-not inventoryTag None)
      (do
        (self.checkForValidationViewHelper (inventoryTag.getHelper))
        (setv validationViewHelper (inventoryTag.getHelper))
        (setv viewObject (validationViewHelper.getViewObject))
        (when (!= (viewObject.getTypeId) InventoryItemView.TYPE_ID)
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Must have ")
          (stringBuffer.append "InventoryItemView and not: ")
          (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type (inventoryTag.getHelper)))))
          (raise (Exception (str stringBuffer))))
        (return viewObject))
      (raise (Exception "Must have parent tag.")))
    None)
  (defn getDownloadableInventoryItemView [self #^ HelperTag inventoryTag]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
    (import taghelpers.ValidationViewHelper [ValidationViewHelper])
    (import tags.HelperTag [HelperTag])
    (import views.admin.inventory.download.DownloadableInventoryItemView [DownloadableInventoryItemView])
    (if (is-not inventoryTag None)
      (do
        (self.checkForValidationViewHelper (inventoryTag.getHelper))
        (setv validationViewHelper (inventoryTag.getHelper))
        (setv viewObject (validationViewHelper.getViewObject))
        (when (!= (viewObject.getTypeId) DownloadableInventoryItemView.TYPE_ID)
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Must have ")
          (stringBuffer.append "DownloadableInventoryItemView and not: ")
          (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type (inventoryTag.getHelper)))))
          (raise (Exception (str stringBuffer))))
        (return viewObject))
      (raise (Exception "Must have parent tag.")))
    None)
  (defn getRequestMapInterface [self #^ HelperTag inventoryTag]
    (import org.allbinary.logic.communication.http.request.RequestMapInterface [RequestMapInterface])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
    (import taghelpers.ValidationViewHelper [ValidationViewHelper])
    (import tags.HelperTag [HelperTag])
    (import views.admin.inventory.InventoryItemView [InventoryItemView])
    (import views.admin.inventory.download.DownloadableInventoryItemView [DownloadableInventoryItemView])
    (if (is-not inventoryTag None)
      (do
        (self.checkForValidationViewHelper (inventoryTag.getHelper))
        (setv validationViewHelper (inventoryTag.getHelper))
        (setv viewObject (validationViewHelper.getViewObject))
        (when (and (!= (viewObject.getTypeId) InventoryItemView.TYPE_ID) (!= (viewObject.getTypeId) DownloadableInventoryItemView.TYPE_ID))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Must have ")
          (stringBuffer.append "specific TYPE_ID and not: ")
          (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type (inventoryTag.getHelper)))))
          (raise (Exception (str stringBuffer))))
        (return viewObject))
      (raise (Exception "Must have parent tag.")))
    None)
  (defn checkForValidationViewHelper [self #^ object helperObject]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import taghelpers.ValidationViewHelper [ValidationViewHelper])
    (when (not (isinstance helperObject ValidationViewHelper))
      (setv stringBuffer (StringMaker))
      (stringBuffer.append "Must have ")
      (stringBuffer.append "ValidationViewHelper")
      (stringBuffer.append "and not: ")
      (stringBuffer.append (. (__import__ "java.lang.JavaRuntimeStatic" :fromlist ["java_class_name"]) (java_class_name (type helperObject))))
      (raise (Exception (str stringBuffer))))
    None))

; from org.allbinary.logic.communication.http.request.RequestMapInterface import RequestMapInterface
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.visual.transform.TransformInterface import TransformInterface
; from taghelpers.ValidationViewHelper import ValidationViewHelper
; from tags.HelperTag import HelperTag
; from views.admin.inventory.InventoryItemView import InventoryItemView
; from views.admin.inventory.download.DownloadableInventoryItemView import DownloadableInventoryItemView
(defn _InventoryItemViewParentTagHelper_instance []
  (return (InventoryItemViewParentTagHelper)))

(lazy_static InventoryItemViewParentTagHelper "instance" _InventoryItemViewParentTagHelper_instance)

