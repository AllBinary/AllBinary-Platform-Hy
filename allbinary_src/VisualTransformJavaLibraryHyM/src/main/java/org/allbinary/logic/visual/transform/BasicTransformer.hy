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
; package org.allbinary.logic.visual.transform
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.logic.visual.transform.AbTransformer [AbTransformer])
(defclass [java_inherited_overloads] BasicTransformer [AbTransformer]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "streamUtil" None))
    (. (vars self) (setdefault "abeClientInformation" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.logic.io.StreamUtil [StreamUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.streamUtil (StreamUtil.getInstance))
    (when (not-in "abeClientInformation" (vars self))
      (setv self.abeClientInformation None))
    None)
  (defn __init__ [self #^ AbeClientInformationInterface abeClientInformation #^ TransformInfoInterface transformInfoInterface]
    (__class__._java_defaults self)
    (import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface [AbeClientInformationInterface])
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (. (super) (__init__ transformInfoInterface))
    (__class__._init_fields self)
    (setv self.abeClientInformation abeClientInformation)
    (self.setTemplateAsInputStream)
    None)
  (defn setEncryptedTemplateFileAsInputStream [self #^ AbFile file]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.data.tree.dom.BasicUriResolver [BasicUriResolver])
    (import org.allbinary.logic.control.crypt.jcehelper.AbCrypt [AbCrypt])
    (import org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory [KeySpecFactory])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.system.security.AbKeys [AbKeys])
    (import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData [TransformInfoTemplateData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv outputStream None)
    (setv inputStream None)
    (try
      (setv outputStream (ByteArrayOutputStream))
      (setv inputStream (AbFileInputStream.createFromAbFile file))
      (setv outputStream (self.streamUtil.get inputStream outputStream (* [0] 16384)))
      (setv abCrypt (AbCrypt KeySpecFactory.DESEDE (. (AbKeys.getInstance) (getKey self.abeClientInformation (file.getAbsolutePath)))))
      (setv decrypted (abCrypt.decrypt (outputStream.toByteArray)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (self.logUtil.putF (+ "Decrypted Template: \n" (java_str (java_new_string decrypted))) self "setEncryptedTemplateFileAsInputStream(file)"))
      (self.setInputStream (ByteArrayInputStream decrypted))
      (self.setURIResolver (BasicUriResolver (. (TransformInfoTemplateData.getInstance) ENCRYPTED_EXTENSION)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (setv stringBuffer (StringMaker))
          (stringBuffer.append "Failed to get Encrypted File: ")
          (stringBuffer.append (file.getPath))
          (stringBuffer.append " \nName:")
          (stringBuffer.append (file.getName))
          (self.logUtil.put (str stringBuffer) self "setEncryptedTemplateFileAsInputStream()" e))
        (raise e))
      (finally
        (self.streamUtil.close outputStream)
        (self.streamUtil.close inputStream)))
    None)
  (defn setEncryptedTemplateAsInputStream [self]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.data.tree.dom.BasicUriResolver [BasicUriResolver])
    (import org.allbinary.logic.control.crypt.jcehelper.AbCrypt [AbCrypt])
    (import org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory [KeySpecFactory])
    (import org.allbinary.logic.system.security.AbKeys [AbKeys])
    (import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData [TransformInfoTemplateData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv outputStream None)
    (setv inputStream None)
    (try
      (setv outputStream (ByteArrayOutputStream))
      (setv inputStream (ByteArrayInputStream (java_get_bytes (. (self.getTransformInfoInterface) (getTemplate)))))
      (setv outputStream (self.streamUtil.get inputStream outputStream (* [0] 16384)))
      (setv abCrypt (AbCrypt KeySpecFactory.DESEDE (. (AbKeys.getInstance) (getKey self.abeClientInformation (. (self.getTransformInfoInterface) (getName))))))
      (setv decrypted (abCrypt.decrypt (outputStream.toByteArray)))
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (self.logUtil.putF (+ "Decrypted Template: \n" (if (is-not (setx _js (str decrypted)) None) _js "null")) self "setEncryptedTemplateAsInputStream()"))
      (self.setInputStream (ByteArrayInputStream decrypted))
      (self.setURIResolver (BasicUriResolver (. (TransformInfoTemplateData.getInstance) ENCRYPTED_EXTENSION)))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (self.logUtil.put (+ "Failed to set with template: " (java_str (. (self.getTransformInfoInterface) (getTemplateFilePath)))) self "setEncryptedTemplateFileAsInputStream()" e))
        (raise e))
      (finally
        (self.streamUtil.close outputStream)
        (self.streamUtil.close inputStream)))
    None)
  (defn setTemplateAsInputStream [self]
    (import java.io.ByteArrayInputStream [ByteArrayInputStream])
    (import java.io.ByteArrayOutputStream [ByteArrayOutputStream])
    (import java.io.InputStream [InputStream])
    (import org.allbinary.data.tree.dom.BasicUriResolver [BasicUriResolver])
    (import org.allbinary.logic.io.AbFileInputStream [AbFileInputStream])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.io.path.PathUtil [PathUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData [TransformInfoTemplateData])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory [LogConfigTypeFactory])
    (import org.allbinary.logic.communication.log.config.type.LogConfigTypes [LogConfigTypes])
    (setv inputStream None)
    (setv outputStream None)
    (try
      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
        (self.logUtil.putF (. (self.getTransformInfoInterface) (log)) self "setTemplateAsInputStream()"))
      (setv transformInfoTemplateData (TransformInfoTemplateData.getInstance))
      (setv pathUtil (PathUtil.getInstance))
      (if (is-not (. (self.getTransformInfoInterface) (getTemplateFilePath)) None)
        (do
          (setv extension (pathUtil.getExtensionWithAbPath (. (self.getTransformInfoInterface) (getTemplateFilePath))))
          (setv filePath (pathUtil.getWithoutExtensionWithAbPath (. (self.getTransformInfoInterface) (getTemplateFilePath))))
          (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
            (self.logUtil.putF (. (self.getTransformInfoInterface) (log)) self "setTemplateAsInputStream()"))
          (cond
            (= (java_compare_to extension transformInfoTemplateData.UNCRYPTED_EXTENSION) 0)
              (do
                (setv stringBuffer (StringMaker))
                (stringBuffer.append filePath)
                (stringBuffer.append (. (AbPathData.getInstance) EXTENSION_SEP))
                (stringBuffer.append transformInfoTemplateData.ENCRYPTED_EXTENSION)
                (setv encFile (AbFile.createAbFile (str stringBuffer)))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
                  (self.logUtil.putF (. (self.getTransformInfoInterface) (log)) self "setTemplateAsInputStream()"))
                (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
                  (setv stringBuffer (StringMaker))
                  (stringBuffer.append "Encrypted Template File isFile=")
                  (stringBuffer.appendboolean (java_predicate encFile "isFile"))
                  (stringBuffer.append "\nEncTemplateFilePath: ")
                  (stringBuffer.append (encFile.getPath))
                  (self.logUtil.putF (str stringBuffer) self "setTemplateAsInputStream()"))
                (if (java_predicate encFile "isFile")
                  (do
                    (self.setEncryptedTemplateFileAsInputStream encFile)
                    (return))
                  (do
                    (setv file (AbFile.createAbFileFromAbPath (. (self.getTransformInfoInterface) (getTemplateFilePath))))
                    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
                      (self.logUtil.putF (. (self.getTransformInfoInterface) (log)) self "setTemplateAsInputStream()"))
                    (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
                      (self.logUtil.putF (+ "Template File isFile=" (java_str (java_predicate file "isFile"))) self "setTemplateAsInputStream()"))
                    (when (java_predicate file "isFile")
                      (setv inputStream (AbFileInputStream.createFromAbFile file))
                      (setv outputStream (ByteArrayOutputStream))
                      (setv outputStream (self.streamUtil.get inputStream outputStream (* [0] 16384)))
                      (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORY))
                        (self.logUtil.putF (+ "Template: " (if (is-not (setx _js (str outputStream)) None) _js "null")) self "getTemplateAsInputStream()"))
                      (self.setInputStream (ByteArrayInputStream (outputStream.toByteArray)))
                      (self.setURIResolver (BasicUriResolver transformInfoTemplateData.UNCRYPTED_EXTENSION))
                      (return)))))
            (= (java_compare_to extension transformInfoTemplateData.ENCRYPTED_EXTENSION) 0)
              (do
                (setv stringBuffer (StringMaker))
                (stringBuffer.append filePath)
                (stringBuffer.append (. (AbPathData.getInstance) EXTENSION_SEP))
                (stringBuffer.append transformInfoTemplateData.ENCRYPTED_EXTENSION)
                (setv file (AbFile.createAbFile (str stringBuffer)))
                (when (java_predicate file "isFile")
                  (self.setEncryptedTemplateFileAsInputStream file)))
            True
              (raise (Exception (+ "View Template File Type Is Not Recognized: " (java_str (. (self.getTransformInfoInterface) (getTemplateFilePath))))))))
        (self.setEncryptedTemplateAsInputStream))
      (except [e Exception]
        (when (LogConfigTypes.LOGGING.contains (. (LogConfigTypeFactory.getInstance) TAGHELPERFACTORYERROR))
          (self.logUtil.put "Failed to get Template Data" self "setTemplateAsInputStream()" e))
        (raise e))
      (finally
        (self.streamUtil.close outputStream)
        (self.streamUtil.close inputStream)))
    (raise (Exception "Error setTemplateAsInputStream()"))))

; from java.io.ByteArrayInputStream import ByteArrayInputStream
; from java.io.ByteArrayOutputStream import ByteArrayOutputStream
; from java.io.InputStream import InputStream
; from javax.xml.transform.URIResolver import URIResolver
; from org.allbinary.data.tree.dom.BasicUriResolver import BasicUriResolver
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.control.crypt.jcehelper.AbCrypt import AbCrypt
; from org.allbinary.logic.control.crypt.jcehelper.KeySpecFactory import KeySpecFactory
; from org.allbinary.logic.io.AbFileInputStream import AbFileInputStream
; from org.allbinary.logic.io.StreamUtil import StreamUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.io.path.PathUtil import PathUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.logic.system.security.AbKeys import AbKeys
; from org.allbinary.logic.system.security.licensing.AbeClientInformationInterface import AbeClientInformationInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.logic.visual.transform.info.template.TransformInfoTemplateData import TransformInfoTemplateData
; from org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory import LogConfigTypeFactory
; from org.allbinary.logic.communication.log.config.type.LogConfigTypes import LogConfigTypes

