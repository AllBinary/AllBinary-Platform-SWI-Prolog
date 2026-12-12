% Generated Code Do Not Modify

jclass('JcBasicStoreFrontsEntity', 'JcInitSql', [], [f_logUtil = null, f_tableName_BasicStoreFrontsEntity = null], [], 'org.allbinary.business.context.modules.storefronts', class).

jmethod('JcBasicStoreFrontsEntity', s, jclinit, [],
    [nop,
        do(scall('JcInitSql', jclinit, []))]).

    
jmethod('JcBasicStoreFrontsEntity', s, jnew, [],
    [ret(alloc('JcBasicStoreFrontsEntity', jinit_JcBasicStoreFrontsEntity, [], false))]).

jmethod('JcBasicStoreFrontsEntity', i, jinit_JcBasicStoreFrontsEntity, [],
    [nop,
        do(nv(this, 'JcInitSql', jinit_JcInitSql, [new('JcUserDbInitInfo', [])])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_tableName_BasicStoreFrontsEntity), "storefronts"),
        do(send(this, jm_setTable, [fld(this, f_tableName_BasicStoreFrontsEntity)]))]).

    
jmethod('JcBasicStoreFrontsEntity', i, jm_getStoreFrontInterface, [l_name],
    [nop,
        local(l_keysAndValues, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_keysAndValues, jm_put, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), l_name])),
        local(l_storeHashMap, sup(this, 'JcInitSql', jm_getRow, [l_keysAndValues])),
        if(eq(l_storeHashMap, null), [
            throw(new('JcException', [cat(str("No Such Store: "), str(l_name))]))], []),
        if(send(sf('JcLogConfigTypes', 'LOGGING'), jm_contains, [fld(scall('JcLogConfigTypeFactory', jm_getInstance, []), f_FACTORYERROR)]), [
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("StoreFront: "), str(send(l_storeHashMap, jm_toString, []))), this, "getStore()"]))], []),
        ret(new('JcBasicStoreFront', [l_storeHashMap]))]).

