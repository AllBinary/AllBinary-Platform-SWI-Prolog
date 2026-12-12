% Generated Code Do Not Modify

jclass('JcTransformInfoRequestHelper', 'JcModifyTable', [], [f_logUtil = null, f_transformInfoInterface = null], [], 'taghelpers.transform.info', class).

jmethod('JcTransformInfoRequestHelper', s, jclinit, [],
    [nop,
        do(scall('JcModifyTable', jclinit, []))]).

    
jmethod('JcTransformInfoRequestHelper', s, jnew, [l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcTransformInfoRequestHelper', jinit_JcTransformInfoRequestHelper, [l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcTransformInfoRequestHelper', i, jinit_JcTransformInfoRequestHelper, [l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcModifyTable', jinit_JcModifyTable, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_transformInfoInterface), new('JcTransformInfoHttpStoreNoManipulation', [l_propertiesHashMap, l_pageContext]))]).

    
jmethod('JcTransformInfoRequestHelper', i, jm_update, [],
    [nop,
        try([
            local(l_success, "Updated Successfully"),
            local(l_hashMapData, send(fld(this, f_transformInfoInterface), jm_toHashMap, [])),
            do(send(scall('JcTransformInfoEntityBuilder', jm_getInstance, []), jm_update, [l_hashMapData])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "update()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to update storefronts table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "update()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcTransformInfoRequestHelper', i, jm_insert, [],
    [nop,
        try([
            local(l_success, "Added TransformInfo Successfully"),
            local(l_values, send(fld(this, f_transformInfoInterface), jm_toVector, [])),
            do(send(scall('JcTransformInfoEntityBuilder', jm_getInstance, []), jm_insert, [l_values])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "insert()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to add storefronts table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "insert()", l_e]))], []),
            ret(l_error)])], none)]).

    
jmethod('JcTransformInfoRequestHelper', i, jm_delete, [],
    [nop,
        try([
            local(l_success, "Delete Successfully"),
            do(send(scall('JcTransformInfoEntityBuilder', jm_getInstance, []), jm_delete, [send(fld(this, f_transformInfoInterface), jm_getKey, [])])),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGS)]), [
                do(send(fld(this, f_logUtil), jm_putF, [l_success, this, "delete()"]))], []),
            ret(l_success)], [c(['JcException'], l_e, [
            local(l_error, "Failed to delete storefronts table"),
            if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_SQLTAGSERROR)]), [
                do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "delete()", l_e]))], []),
            ret(l_error)])], none)]).

