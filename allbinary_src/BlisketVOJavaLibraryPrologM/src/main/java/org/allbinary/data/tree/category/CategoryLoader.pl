% Generated Code Do Not Modify

jclass('JcCategoryLoader', 'JcCategoryModifierTree', ['JcCategoryLoaderInterface'], [f_logUtil_CategoryLoader = null], [], 'org.allbinary.data.tree.category', class).

jmethod('JcCategoryLoader', s, jclinit, [],
    [nop,
        do(scall('JcCategoryModifierTree', jclinit, []))]).

    
jmethod('JcCategoryLoader', s, jnew, [l_categoryFactoryInterface],
    [ret(alloc('JcCategoryLoader', jinit_JcCategoryLoader, [l_categoryFactoryInterface], false))]).

jmethod('JcCategoryLoader', i, jinit_JcCategoryLoader, [l_categoryFactoryInterface],
    [nop,
        do(nv(this, 'JcCategoryModifierTree', jinit_JcCategoryModifierTree, [l_categoryFactoryInterface])),
        set(fld(this, f_logUtil_CategoryLoader), scall('JcLogUtil', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil_CategoryLoader), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)"]))], [])]).

    
jmethod('JcCategoryLoader', i, jm_getDoc, [l_categoryInterface],
    [nop,
        try([
            if(ne(send(send(l_categoryInterface, jm_getProperties, []), jm_getPath, [send(l_categoryInterface, jm_getHierarchy, [])]), null), [
                if(eq(send(send(l_categoryInterface, jm_getHierarchy, []), jm_getLevel, []), 1), [
                    local(l_rootAbFile, scall('JcAbFile', jm_createAbFileFromAbPath, [send(l_categoryInterface, jm_getRootFilePath, [])])),
                    if(not(send(l_rootAbFile, jm_isDirectory, [])), [
                        do(send(l_rootAbFile, jm_mkdirs, [])),
                        if(not(send(l_rootAbFile, jm_isDirectory, [])), [
                            throw(new('JcException', ["Could Not Create Directory"]))], []),
                        do(send(this, jm_save, [l_categoryInterface]))], [])], []),
                local(l_fileAbPath, send(l_categoryInterface, jm_getFilePath, [])),
                local(l_cryptFileReader, new('JcCryptFileReader', [fld(scall('JcCategoryData', jm_getInstance, []), f_UNCRYPTED_EXTENSION), fld(scall('JcCategoryData', jm_getInstance, []), f_ENCRYPTED_EXTENSION)])),
                local(l_document, scall('JcDomDocumentHelper', jm_create, [send(l_cryptFileReader, jm_get, [l_fileAbPath])])),
                ret(l_document)], [
                throw(new('JcException', ["Null Category"]))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                try([
                    do(send(l_categoryInterface, jm_log, []))], [c(['JcException'], l_e2, [
                    do(send(fld(this, f_logUtil_CategoryLoader), jm_put, ["Could Not Log Category", this, "getDoc", l_e]))])], none),
                do(send(fld(this, f_logUtil_CategoryLoader), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "getDoc", l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryLoader', i, jm_get, [l_categoryInterface],
    [ret(overload(this, [jm_get__1, jm_get__2], [['L:JcCategoryInterface'], ['L:JcDocument']], [l_categoryInterface]))]).

jmethod('JcCategoryLoader', i, jm_get__1, [l_categoryInterface],
    [nop,
        try([
            local(l_document, send(this, jm_getDoc, [l_categoryInterface])),
            local(l_categoryNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME), send(l_document, jm_getChildNodes, [])])),
            ret(send(this, jm_addProperties, [l_categoryInterface, send(l_categoryNode, jm_getChildNodes, [])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryLoader), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_GET), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryLoader', i, jm_get__2, [l_document],
    [nop,
        try([
            local(l_categoryNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME), send(l_document, jm_getChildNodes, [])])),
            local(l_loadedCategoryInterface, send(fld(this, f_categoryFactoryInterface), jm_getRootInstanceFromNode, [l_categoryNode])),
            ret(send(this, jm_addProperties, [l_loadedCategoryInterface, send(l_categoryNode, jm_getChildNodes, [])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryLoader), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_GET), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryLoader', i, jm_getAll, [l_categoryInterface],
    [ret(overload(this, [jm_getAll__1, jm_getAll__2], [['L:JcCategoryInterface'], ['L:JcDocument']], [l_categoryInterface]))]).

jmethod('JcCategoryLoader', i, jm_getAll__1, [l_categoryInterface],
    [nop,
        try([
            local(l_document, send(this, jm_getDoc, [l_categoryInterface])),
            ret(send(this, jm_getAll, [l_document]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryLoader), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_GET), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryLoader', i, jm_getAll__2, [l_document],
    [nop,
        try([
            local(l_categoryNode, scall('JcDomSearchHelper', jm_getNode, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME), send(l_document, jm_getChildNodes, [])])),
            local(l_loadedCategoryInterface, send(fld(this, f_categoryFactoryInterface), jm_getRootInstanceFromNode, [l_categoryNode])),
            ret(send(this, jm_addProperties, [l_loadedCategoryInterface, send(l_categoryNode, jm_getChildNodes, [])]))], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryLoader), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_GET), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryLoader', i, jm_getAll, [l_parentCategoryInterface, l_categoryNodeList],
    [nop,
        try([
            if(ne(l_categoryNodeList, null), [
                for([local(l_index, 0)], cmp(lt, l_index, send(l_categoryNodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                    local(l_categoryNode, send(l_categoryNodeList, jm_item, [l_index])),
                    if(and(ne(l_categoryNode, null), eq(send(send(l_categoryNode, jm_getNodeName, []), jm_compareTo, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)]), 0)), [
                        local(l_categoryInterface, send(fld(this, f_categoryFactoryInterface), jm_getInstance, [send(send(l_parentCategoryInterface, jm_getHierarchy, []), jm_getRoot, []), l_parentCategoryInterface, l_categoryNode])),
                        do(send(l_parentCategoryInterface, jm_addChild, [l_categoryInterface]))], [])])], []),
            ret(l_parentCategoryInterface)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryLoader), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_GET), l_e]))], []),
            ret(null)])], none)]).

    
jmethod('JcCategoryLoader', i, jm_addProperties, [l_loadedCategoryInterface, l_categoryNodeList],
    [nop,
        try([
            if(ne(l_categoryNodeList, null), [
                for([local(l_index, 0)], cmp(lt, l_index, send(l_categoryNodeList, jm_getLength, [])), [do(pre(l_index, i, 1))], [
                    local(l_categoryNode, send(l_categoryNodeList, jm_item, [l_index])),
                    if(and(ne(l_categoryNode, null), eq(send(send(l_categoryNode, jm_getNodeName, []), jm_compareTo, [fld(scall('JcCategoryData', jm_getInstance, []), f_NAME)]), 0)), [
                        local(l_categoryPropertiesInterface, new('JcCategoryProperties', [l_categoryNode])),
                        do(send(l_loadedCategoryInterface, jm_addChildProperty, [l_categoryPropertiesInterface]))], [])])], []),
            ret(l_loadedCategoryInterface)], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryLoader), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_GET), l_e]))], []),
            ret(null)])], none)]).

