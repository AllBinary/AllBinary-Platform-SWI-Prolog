% Generated Code Do Not Modify

jclass('JcCategoryModifierTree', 'JcCategoryPrivateTree', ['JcCategoryModifierTreeInterface'], [f_logUtil_CategoryModifierTree = null, f_commonStrings = null, f_directory = null], [], 'org.allbinary.data.tree.category', class).

jmethod('JcCategoryModifierTree', s, jclinit, [],
    [nop,
        do(scall('JcCategoryPrivateTree', jclinit, []))]).

    
jmethod('JcCategoryModifierTree', s, jnew, [l_categoryFactoryInterface],
    [ret(alloc('JcCategoryModifierTree', jinit_JcCategoryModifierTree, [l_categoryFactoryInterface], false))]).

jmethod('JcCategoryModifierTree', i, jinit_JcCategoryModifierTree, [l_categoryFactoryInterface],
    [nop,
        do(nv(this, 'JcCategoryPrivateTree', jinit_JcCategoryPrivateTree, [l_categoryFactoryInterface])),
        set(fld(this, f_logUtil_CategoryModifierTree), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_directory), scall('JcDirectory', jm_getInstance, [])),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
            do(send(fld(this, f_logUtil_CategoryModifierTree), jm_putF, [fld(fld(this, f_commonStrings), f_START), this, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)"]))], [])]).

    
jmethod('JcCategoryModifierTree', i, jm_insert, [l_parentCategoryInterface, l_newChildCategoryInterface],
    [nop,
        try([
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                do(send(fld(this, f_logUtil_CategoryModifierTree), jm_putF, ["Inserting", this, "insert()"]))], []),
            if(send(send(l_parentCategoryInterface, jm_isValid, []), jm_booleanValue, []), [
                do(send(l_parentCategoryInterface, jm_addChild, [l_newChildCategoryInterface])),
                local(l_directoryToBeCreatedAbPath, new('JcAbPath', [cat(str(send(send(l_newChildCategoryInterface, jm_getRootFilePath, []), jm_toString, [])), str(send(send(l_newChildCategoryInterface, jm_getPath, []), jm_toString, []))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
                do(send(fld(this, f_directory), jm_create, [l_directoryToBeCreatedAbPath])),
                if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_CATEGORY)]), [
                    do(send(fld(this, f_logUtil_CategoryModifierTree), jm_putF, ["Saving", this, "insert()"]))], []),
                do(send(this, jm_save, [l_parentCategoryInterface])),
                do(send(this, jm_save, [l_newChildCategoryInterface]))], [
                throw(new('JcException', ["Will Not Add Null Category"]))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryModifierTree), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, "insert", l_e]))], [])])], none)]).

    
jmethod('JcCategoryModifierTree', i, jm_delete, [l_parentCategoryInterface, l_existingChildCategoryInterface],
    [nop,
        try([
            if(send(send(l_parentCategoryInterface, jm_isValid, []), jm_booleanValue, []), [
                do(send(l_parentCategoryInterface, jm_addChild, [l_existingChildCategoryInterface])),
                local(l_directoryToBeDeletedAbPath, new('JcAbPath', [cat(str(send(send(l_existingChildCategoryInterface, jm_getRootFilePath, []), jm_toString, [])), str(send(send(l_existingChildCategoryInterface, jm_getPath, []), jm_toString, []))), fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING)])),
                do(send(this, jm_delete, [l_existingChildCategoryInterface])),
                do(send(l_parentCategoryInterface, jm_removeChild, [l_existingChildCategoryInterface])),
                do(send(this, jm_save, [l_parentCategoryInterface])),
                do(send(fld(this, f_directory), jm_remove, [l_directoryToBeDeletedAbPath]))], [
                throw(new('JcException', ["Will Not Add Null Category"]))])], [c(['JcException'], l_e, [
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLLOGGING)]), [
                do(send(fld(this, f_logUtil_CategoryModifierTree), jm_put, [fld(fld(this, f_commonStrings), f_FAILURE), this, fld(fld(this, f_commonStrings), f_delete), l_e]))], [])])], none)]).

