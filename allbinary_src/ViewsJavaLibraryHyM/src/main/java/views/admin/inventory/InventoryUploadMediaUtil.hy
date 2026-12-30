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
; package views.admin.inventory
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass InventoryUploadMediaUtil []
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.visual.media.MediaUtil [MediaUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.mediaUtil (MediaUtil.getInstance))
    (setv self.LARGEWIDTH 1024)
    (setv self.LARGEHEIGHT 1024)
    (setv self.MEDIUMWIDTH 256)
    (setv self.MEDIUMHEIGHT 256)
    (setv self.SMALLWIDTH 128)
    (setv self.SMALLHEIGHT 128)
    (setv self.SMALL "Small")
    (setv self.MEDIUM "Medium")
    (setv self.LARGE "Large")
    (when (not-in "storeFrontInterface" (vars self))
      (setv self.storeFrontInterface None))
    (when (not-in "itemInterface" (vars self))
      (setv self.itemInterface None))
    None)
  (defn __init__ [self #^ StoreFrontInterface storeFrontInterface #^ ItemInterface itemInterface]
    (import org.allbinary.business.context.modules.storefront.StoreFrontInterface [StoreFrontInterface])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (__class__._init_fields self)
    (setv self.storeFrontInterface storeFrontInterface)
    (setv self.itemInterface itemInterface)
    None)
  (defn saveFiles [self #^ (get list int) byteArray #^ str fileName #^ MediaData mediaData]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import org.allbinary.business.user.commerce.inventory.item.ItemInterface [ItemInterface])
    (import org.allbinary.globals.URLGLOBALS [URLGLOBALS])
    (import org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton [UploadMediaSingleton])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.FileUtil [FileUtil])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.string.StringValidationUtil [StringValidationUtil])
    (import org.allbinary.logic.visual.media.MediaData [MediaData])
    (import org.allbinary.logic.visual.media.MediaTypeData [MediaTypeData])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF (+ "Start FileName: " (if (is-not fileName None) fileName "null")) self "saveFiles()"))
    (when (. (StringValidationUtil.getInstance) (isEmpty fileName))
      (raise (Exception "Image File Name Was Null")))
    (setv fileUtil (FileUtil.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (URLGLOBALS.getWebappPath))
    (stringBuffer.append (self.storeFrontInterface.getCurrentHostNamePath))
    (stringBuffer.append (self.itemInterface.getCategory))
    (setv fullPath (str stringBuffer))
    (setv imageDirectoryFile (AbFile.createAbFile fullPath))
    (when (not (java_predicate imageDirectoryFile "isDirectory"))
      (raise (Exception "Unable to save file to non existant directory")))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append fullPath)
    (stringBuffer.append fileName)
    (stringBuffer.append (. (AbPathData.getInstance) EXTENSION_SEP))
    (stringBuffer.append (mediaData.getName))
    (setv originalImageFile (AbFile.createAbFile (str stringBuffer)))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (self.logUtil.putF (+ "Saving Original Image: " (java_str originalImageFile)) self "saveFiles()"))
    (originalImageFile.createNewFile)
    ((if (= (. (type fileUtil) __name__) "FileUtil") (getattr fileUtil "write_j2_1" fileUtil.write) fileUtil.write) (ByteArrayInputStream byteArray) originalImageFile)
    (setv uploadMedia (UploadMediaSingleton.getInstance))
    (setv isMediaSupported (or (uploadMedia.isWriterSupported (mediaData.getName)) (uploadMedia.isReaderSupported (mediaData.getName))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (stringBuffer.delete 0 (stringBuffer.length))
      (stringBuffer.append "Is Image Type: ")
      (stringBuffer.append (mediaData.getName))
      (stringBuffer.append " supported: ")
      (stringBuffer.appendboolean isMediaSupported)
      (self.logUtil.putF (str stringBuffer) self "saveFiles()"))
    (setv defaultMediaData (MediaData.getDefault))
    (self.setFileNames fileName)
    (when isMediaSupported
      (setv isMediaResizable (uploadMedia.isWriterMedia (mediaData.getName) (. (MediaTypeData.getInstance) RESIZABLE_MEDIA)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
        (stringBuffer.delete 0 (stringBuffer.length))
        (stringBuffer.append "Is ")
        (stringBuffer.append (str mediaData))
        (stringBuffer.append " Image Resize Supported:")
        (stringBuffer.appendboolean (uploadMedia.isSupported (mediaData.getName)))
        (stringBuffer.append " WriterMedia: ")
        (stringBuffer.appendboolean isMediaResizable)
        (self.logUtil.putF (str stringBuffer) self "saveFiles()"))
      (if isMediaResizable
        (do
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
            (self.logUtil.putF (+ "Saving Small Image: " (if (is-not (setx _js (self.itemInterface.getSmallImage)) None) _js "null")) self "saveFiles()"))
          (self.mediaUtil.saveImageFile originalImageFile (self.itemInterface.getSmallImage) fullPath mediaData self.SMALLWIDTH self.SMALLHEIGHT)
          (self.mediaUtil.saveImageFile originalImageFile (self.itemInterface.getMediumImage) fullPath mediaData self.MEDIUMWIDTH self.MEDIUMHEIGHT)
          (self.mediaUtil.saveImageFile originalImageFile (self.itemInterface.getLargeImage) fullPath mediaData self.LARGEWIDTH self.LARGEHEIGHT))
        (do
          (setv isConvertable (mediaData.isConvertableTo defaultMediaData))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
            (stringBuffer.delete 0 (stringBuffer.length))
            (stringBuffer.append "Converting: ")
            (stringBuffer.append (defaultMediaData.getName))
            (stringBuffer.append " into ")
            (stringBuffer.append (mediaData.getName))
            (stringBuffer.append " if Convertable is it: ")
            (stringBuffer.appendboolean isConvertable)
            (self.logUtil.putF (str stringBuffer) self "saveFiles()"))
          (if isConvertable
            (do
              (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
                (self.logUtil.putF (+ "Saving Small Image: " (if (is-not (setx _js (self.itemInterface.getSmallImage)) None) _js "null")) self "saveFiles()"))
              (self.mediaUtil.saveImageFile originalImageFile (self.itemInterface.getSmallImage) fullPath defaultMediaData self.SMALLWIDTH self.SMALLHEIGHT)
              (self.mediaUtil.saveImageFile originalImageFile (self.itemInterface.getMediumImage) fullPath defaultMediaData self.MEDIUMWIDTH self.MEDIUMHEIGHT)
              (self.mediaUtil.saveImageFile originalImageFile (self.itemInterface.getLargeImage) fullPath defaultMediaData self.LARGEWIDTH self.LARGEHEIGHT))
            (do
              (setv smallImageFile (AbFile.createAbFile (self.itemInterface.getSmallImage)))
              (smallImageFile.createNewFile)
              ((if (= (. (type fileUtil) __name__) "FileUtil") (getattr fileUtil "write_j2_1" fileUtil.write) fileUtil.write) (ByteArrayInputStream byteArray) smallImageFile)
              (setv mediumImageFile (AbFile.createAbFile (self.itemInterface.getMediumImage)))
              (smallImageFile.createNewFile)
              ((if (= (. (type fileUtil) __name__) "FileUtil") (getattr fileUtil "write_j2_1" fileUtil.write) fileUtil.write) (ByteArrayInputStream byteArray) mediumImageFile)
              (setv largeImageFile (AbFile.createAbFile (self.itemInterface.getSmallImage)))
              (largeImageFile.createNewFile)
              ((if (= (. (type fileUtil) __name__) "FileUtil") (getattr fileUtil "write_j2_1" fileUtil.write) fileUtil.write) (ByteArrayInputStream byteArray) largeImageFile))))))
    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) CATEGORY))
      (setv commonStrings (CommonStrings.getInstance))
      (self.logUtil.putF commonStrings.END self "saveFiles()"))
    (return self.itemInterface))
  (defn setFileNames [self #^ str fileName]
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.media.MediaData [MediaData])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (self.itemInterface.getId))
    (stringBuffer.append (. (AbPathData.getInstance) EXTENSION_SEP))
    (stringBuffer.append (. (MediaData.getDefault) (getName)))
    (setv END (str stringBuffer))
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append fileName)
    (stringBuffer.append self.SMALL)
    (stringBuffer.append END)
    (setv newImageFileName (str stringBuffer))
    (self.itemInterface.setSmallImage newImageFileName)
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append fileName)
    (stringBuffer.append self.MEDIUM)
    (stringBuffer.append END)
    (setv newImageFileName (str stringBuffer))
    (self.itemInterface.setMediumImage newImageFileName)
    (stringBuffer.delete 0 (stringBuffer.length))
    (stringBuffer.append fileName)
    (stringBuffer.append self.LARGE)
    (stringBuffer.append END)
    (setv newImageFileName (str stringBuffer))
    (self.itemInterface.setLargeImage newImageFileName)
    None))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from org.allbinary.business.context.modules.storefront.StoreFrontInterface import StoreFrontInterface
; from org.allbinary.business.user.commerce.inventory.item.ItemInterface import ItemInterface
; from org.allbinary.globals.URLGLOBALS import URLGLOBALS
; from org.allbinary.logic.communication.http.file.upload.media.UploadMediaSingleton import UploadMediaSingleton
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.FileUtil import FileUtil
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.string.StringValidationUtil import StringValidationUtil
; from org.allbinary.logic.visual.media.MediaData import MediaData
; from org.allbinary.logic.visual.media.MediaTypeData import MediaTypeData
; from org.allbinary.logic.visual.media.MediaUtil import MediaUtil
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

