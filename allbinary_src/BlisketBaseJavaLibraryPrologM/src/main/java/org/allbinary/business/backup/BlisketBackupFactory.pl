% Generated Code Do Not Modify

jclass('JcBlisketBackupFactory', 'JObject', [], [f_logUtil = null, f_stringUtil = null, f_commonStrings = null, f_directory = null], ['instance' = null], 'org.allbinary.business.backup', class).

jmethod('JcBlisketBackupFactory', s, jclinit, [],
    [nop,
        set(sf('JcBlisketBackupFactory', 'instance'), new('JcBlisketBackupFactory', []))]).

jmethod('JcBlisketBackupFactory', s, jnew, [],
    [ret(alloc('JcBlisketBackupFactory', jinit_JcBlisketBackupFactory, [], false))]).

jmethod('JcBlisketBackupFactory', i, jinit_JcBlisketBackupFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_stringUtil), scall('JcStringUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, []))]).

    
jmethod('JcBlisketBackupFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcBlisketBackupFactory', 'instance'))]).

    
jmethod('JcBlisketBackupFactory', i, jm_getFileBasicArrayList, [l_pathString],
    [nop,
        local(l_path, new('JcAbPath', [l_pathString, fld(fld(this, f_stringUtil), f_EMPTY_STRING)])),
        local(l_file, scall('JcAbFile', jm_createAbFileFromAbPath, [l_path])),
        ret(send(fld(this, f_directory), jm_search, [l_file, true]))]).

    
jmethod('JcBlisketBackupFactory', i, jm_backup, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "backup()"])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_BACKUP_PATH)])),
            local(l_backupPath, send(l_stringBuffer, jm_toString, [])),
            local(l_path, new('JcAbPath', [l_backupPath, fld(fld(this, f_stringUtil), f_EMPTY_STRING)])),
            local(l_fileBasicArrayList, send(this, jm_getFileBasicArrayList, [l_backupPath])),
            do(send(this, jm_backup, [l_fileBasicArrayList, cat(str(send(l_path, jm_toFileSystemString, [])), str("backup.zip"))]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))])], none)]).

    
jmethod('JcBlisketBackupFactory', i, jm_backupViews, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "backupViews()"])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_BACKUP_PATH)])),
            local(l_backupPath, send(l_stringBuffer, jm_toString, [])),
            local(l_path, new('JcAbPath', [l_backupPath, fld(fld(this, f_stringUtil), f_EMPTY_STRING)])),
            local(l_fileBasicArrayList, new('JcBasicArrayListD', [])),
            local(l_storeFrontsEntity, send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, [])),
            local(l_storeFrontNamesBasicArrayList, send(l_storeFrontsEntity, jm_getStoreFrontNames, [])),
            local(l_size, send(l_storeFrontNamesBasicArrayList, jm_size, [])),
            local(l_nextStore, null),
            local(l_viewsPath, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_nextStore, send(l_storeFrontNamesBasicArrayList, jm_get, [l_index])),
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
                do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_VIEWS_PATH)])),
                do(send(l_stringBuffer, jm_append, [l_nextStore])),
                set(l_viewsPath, send(l_stringBuffer, jm_toString, [])),
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, ["Backup Store Views: "])),
                do(send(l_stringBuffer, jm_append, [l_nextStore])),
                do(send(l_stringBuffer, jm_append, [" from: "])),
                do(send(l_stringBuffer, jm_append, [l_viewsPath])),
                do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), this, "backupViews()"])),
                do(send(l_fileBasicArrayList, jm_addAllList, [send(this, jm_getFileBasicArrayList, [l_viewsPath])]))]),
            do(send(this, jm_backup, [l_fileBasicArrayList, cat(str(send(l_path, jm_toFileSystemString, [])), str("backupViews.zip"))]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backupViews()", l_e]))])], none)]).

    
jmethod('JcBlisketBackupFactory', i, jm_backupResources, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "backupResources()"])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_BACKUP_PATH)])),
            local(l_backupPath, send(l_stringBuffer, jm_toString, [])),
            local(l_path, new('JcAbPath', [l_backupPath, fld(fld(this, f_stringUtil), f_EMPTY_STRING)])),
            local(l_fileBasicArrayList, new('JcBasicArrayListD', [])),
            local(l_storeFrontsEntity, send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, [])),
            local(l_storeFrontNamesBasicArrayList, send(l_storeFrontsEntity, jm_getStoreFrontNames, [])),
            local(l_size, send(l_storeFrontNamesBasicArrayList, jm_size, [])),
            local(l_nextStore, null),
            local(l_storeFrontInterface, null),
            local(l_resourcesPath, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_nextStore, send(l_storeFrontNamesBasicArrayList, jm_get, [l_index])),
                set(l_storeFrontInterface, send(l_storeFrontsEntity, jm_getStoreFrontInterface, [l_nextStore])),
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
                do(send(l_stringBuffer, jm_append, [send(l_storeFrontInterface, jm_getCurrentHostNamePath, [])])),
                do(send(l_stringBuffer, jm_append, [send(l_storeFrontInterface, jm_getCategoryPath, [])])),
                set(l_resourcesPath, send(l_stringBuffer, jm_toString, [])),
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, ["Backup Store Resrouces: "])),
                do(send(l_stringBuffer, jm_append, [l_nextStore])),
                do(send(l_stringBuffer, jm_append, [" from: "])),
                do(send(l_stringBuffer, jm_append, [l_resourcesPath])),
                do(scall('JcPreLogUtil', jm_put, [send(l_stringBuffer, jm_toString, []), this, "backupResources()"])),
                do(send(l_fileBasicArrayList, jm_addAllList, [send(this, jm_getFileBasicArrayList, [l_resourcesPath])]))]),
            do(send(this, jm_backup, [l_fileBasicArrayList, cat(str(send(l_path, jm_toFileSystemString, [])), str("backupResources.zip"))]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backupResources()", l_e]))])], none)]).

    
jmethod('JcBlisketBackupFactory', i, jm_backupJsps, [],
    [nop,
        try([
            do(send(fld(this, f_logUtil), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "backupJsps()"])),
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_BACKUP_PATH)])),
            local(l_backupPath, send(l_stringBuffer, jm_toString, [])),
            local(l_path, new('JcAbPath', [l_backupPath, fld(fld(this, f_stringUtil), f_EMPTY_STRING)])),
            local(l_fileBasicArrayList, new('JcBasicArrayListD', [])),
            local(l_storeFrontsEntity, send(scall('JcStoreFrontsEntityFactory', jm_getInstance, []), jm_getStoreFrontsEntityInstance, [])),
            local(l_storeFrontNamesBasicArrayList, send(l_storeFrontsEntity, jm_getStoreFrontNames, [])),
            local(l_size, send(l_storeFrontNamesBasicArrayList, jm_size, [])),
            local(l_nextStore, null),
            for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
                set(l_nextStore, send(l_storeFrontNamesBasicArrayList, jm_get, [l_index])),
                do(scall('JcPreLogUtil', jm_put, [cat(str("Backup Store Jsps: "), str(l_nextStore)), this, "backupJsps()"])),
                do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
                do(send(l_stringBuffer, jm_append, [scall('JcURLGLOBALS', jm_getWebappPath, [])])),
                do(send(l_stringBuffer, jm_append, [l_nextStore])),
                do(send(l_fileBasicArrayList, jm_addAllList, [send(this, jm_getFileBasicArrayList, [send(l_stringBuffer, jm_toString, [])])]))]),
            do(send(this, jm_backup, [l_fileBasicArrayList, cat(str(send(l_path, jm_toFileSystemString, [])), str("backupJsps.zip"))]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backupJsps()", l_e]))])], none)]).

    
jmethod('JcBlisketBackupFactory', i, jm_backup, [l_fileBasicArrayList, l_zipFile],
    [nop,
        try([
            local(l_stringBuffer, new('JcStringMaker', [])),
            do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
            do(send(l_stringBuffer, jm_append, ["ZipFile: "])),
            do(send(l_stringBuffer, jm_append, [l_zipFile])),
            do(send(l_stringBuffer, jm_append, [" BasicArrayList: "])),
            do(send(l_stringBuffer, jm_appendint, [send(l_fileBasicArrayList, jm_size, [])])),
            do(scall('JcPreLogUtil', jm_put, [cat(str("Creating Backup Zip File: "), str(send(l_stringBuffer, jm_toString, []))), this, "backup()"])),
            do(send(scall('JcZipFileUtil', jm_getInstance, []), jm_create, [l_zipFile, l_fileBasicArrayList])),
            do(send(fld(this, f_logUtil), jm_putF, ["Created Backup Zip File", this, "backup()"]))], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "backup()", l_e]))])], none)]).

