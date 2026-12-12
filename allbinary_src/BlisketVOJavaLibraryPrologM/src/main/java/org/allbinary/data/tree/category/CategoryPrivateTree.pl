% Generated Code Do Not Modify

jclass('JcCategoryPrivateTree', 'JObject', [], [f_logUtil = null, f_categoryFactoryInterface = null], [], 'org.allbinary.data.tree.category', class).

jmethod('JcCategoryPrivateTree', s, jclinit, [],
    [nop]).

    
jmethod('JcCategoryPrivateTree', s, jnew, [l_categoryFactoryInterface],
    [ret(alloc('JcCategoryPrivateTree', jinit_JcCategoryPrivateTree, [l_categoryFactoryInterface], false))]).

jmethod('JcCategoryPrivateTree', i, jinit_JcCategoryPrivateTree, [l_categoryFactoryInterface],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
            do(send(fld(this, f_logUtil), jm_putF, [fld(l_commonStrings, f_START), this, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)"]))], []),
        set(fld(this, f_categoryFactoryInterface), l_categoryFactoryInterface)]).

    
jmethod('JcCategoryPrivateTree', i, jm_save, [l_categoryInterface],
    [nop,
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("Saving Category File: "), str(send(l_categoryInterface, jm_getFilePath, []))), this, "save()"]))], []),
        local(l_document, send(new('JcCategoryComponent', [l_categoryInterface]), jm_toXmlDoc, [])),
        local(l_cryptFileWriter, new('JcCryptFileWriter', [fld(scall('JcCategoryData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcCategoryData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)])),
        do(send(l_cryptFileWriter, jm_write, [send(l_categoryInterface, jm_getFilePath, []), l_document])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
            do(send(fld(this, f_logUtil), jm_putF, ["end", this, "save()"]))], [])]).

    
jmethod('JcCategoryPrivateTree', i, jm_delete, [l_categoryInterface],
    [nop,
        if(send(l_categoryInterface, jm_isLeaf, []), [
            local(l_categoryFile, scall('JcAbFile', jm_createAbFileFromAbPath, [send(l_categoryInterface, jm_getFilePath, [])])),
            if(send(l_categoryFile, jm_delete, []), [
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                    do(send(fld(this, f_logUtil), jm_putF, [cat(str("Removed: "), str(send(l_categoryInterface, jm_getFilePath, []))), this, "delete(CategoryInterface)"]))], [])], [])], [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil), jm_putF, ["Not a leaf unable to remove", this, "delete(CategoryInterface)"]))], [])])]).

