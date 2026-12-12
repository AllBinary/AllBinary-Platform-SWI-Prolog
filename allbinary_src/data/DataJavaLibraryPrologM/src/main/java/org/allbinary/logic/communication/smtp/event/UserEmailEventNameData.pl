% Generated Code Do Not Modify

jclass('JcUserEmailEventNameData', 'JObject', [], [f_eventNameId = 0, f_eventHandlerName = null], ['userNameEvenNameHashMap' = null, 'nextId' = 0, 'INSTALLER' = null, 'EXCEPTION' = null, 'LOGGEDEXCEPTION' = null, 'ERROR' = null, 'OUTOFMEMORY' = null, 'ADMINGENERATINGSTATICPAGES' = null, 'STOREERROROCCURRED' = null, 'STOREOUTOFMEMORY' = null, 'STORECREATED' = null, 'STOREOPENED' = null, 'STORECLOSED' = null, 'STOREGENERATINGSTATICPAGES' = null, 'PRODUCTISOUT' = null, 'PRODUCTISAVAILABLE' = null, 'PRODUCTISOLD' = null, 'PRODUCTISONSALE' = null, 'PRODUCTSALEISOVER' = null, 'ORDERPREPROCESSING' = null, 'ORDERPROCESSING' = null, 'ORDERCANCELLED' = null, 'ORDERPARTIALLYSHIPPED' = null, 'ORDERSHIPPED' = null, 'QUOTEREQUEST' = null, 'NEWPASSWORD' = null], 'org.allbinary.logic.communication.smtp.event', class).

jmethod('JcUserEmailEventNameData', s, jclinit, [],
    [nop,
        set(sf('JcUserEmailEventNameData', 'userNameEvenNameHashMap'), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        set(sf('JcUserEmailEventNameData', 'nextId'), 0),
        set(sf('JcUserEmailEventNameData', 'INSTALLER'), new('JcUserEmailEventNameData', ["Installer"])),
        set(sf('JcUserEmailEventNameData', 'EXCEPTION'), new('JcUserEmailEventNameData', ["Exception"])),
        set(sf('JcUserEmailEventNameData', 'LOGGEDEXCEPTION'), new('JcUserEmailEventNameData', ["Logged Exception"])),
        set(sf('JcUserEmailEventNameData', 'ERROR'), new('JcUserEmailEventNameData', ["Error"])),
        set(sf('JcUserEmailEventNameData', 'OUTOFMEMORY'), new('JcUserEmailEventNameData', ["Out Of Memory Error"])),
        set(sf('JcUserEmailEventNameData', 'ADMINGENERATINGSTATICPAGES'), new('JcUserEmailEventNameData', ["Admin Generating Static Pages"])),
        set(sf('JcUserEmailEventNameData', 'STOREERROROCCURRED'), new('JcUserEmailEventNameData', ["Store Error Occurred"])),
        set(sf('JcUserEmailEventNameData', 'STOREOUTOFMEMORY'), new('JcUserEmailEventNameData', ["Store Out Of Memory Error"])),
        set(sf('JcUserEmailEventNameData', 'STORECREATED'), new('JcUserEmailEventNameData', ["Store Created"])),
        set(sf('JcUserEmailEventNameData', 'STOREOPENED'), new('JcUserEmailEventNameData', ["Store Opened"])),
        set(sf('JcUserEmailEventNameData', 'STORECLOSED'), new('JcUserEmailEventNameData', ["Store Closed"])),
        set(sf('JcUserEmailEventNameData', 'STOREGENERATINGSTATICPAGES'), new('JcUserEmailEventNameData', ["Store Generating Static Pages"])),
        set(sf('JcUserEmailEventNameData', 'PRODUCTISOUT'), new('JcUserEmailEventNameData', ["Product Is Out"])),
        set(sf('JcUserEmailEventNameData', 'PRODUCTISAVAILABLE'), new('JcUserEmailEventNameData', ["Product Is Available"])),
        set(sf('JcUserEmailEventNameData', 'PRODUCTISOLD'), new('JcUserEmailEventNameData', ["Product Is Old"])),
        set(sf('JcUserEmailEventNameData', 'PRODUCTISONSALE'), new('JcUserEmailEventNameData', ["Product Is On Sale"])),
        set(sf('JcUserEmailEventNameData', 'PRODUCTSALEISOVER'), new('JcUserEmailEventNameData', ["Product Sale Is Over"])),
        set(sf('JcUserEmailEventNameData', 'ORDERPREPROCESSING'), new('JcUserEmailEventNameData', [sf('JcOrderHistoryData', 'PREPROCESSING')])),
        set(sf('JcUserEmailEventNameData', 'ORDERPROCESSING'), new('JcUserEmailEventNameData', [sf('JcOrderHistoryData', 'PROCESSING')])),
        set(sf('JcUserEmailEventNameData', 'ORDERCANCELLED'), new('JcUserEmailEventNameData', [sf('JcOrderHistoryData', 'CANCELLED')])),
        set(sf('JcUserEmailEventNameData', 'ORDERPARTIALLYSHIPPED'), new('JcUserEmailEventNameData', [sf('JcOrderHistoryData', 'PARTIALLYSHIPPED')])),
        set(sf('JcUserEmailEventNameData', 'ORDERSHIPPED'), new('JcUserEmailEventNameData', [sf('JcOrderHistoryData', 'SHIPPED')])),
        set(sf('JcUserEmailEventNameData', 'QUOTEREQUEST'), new('JcUserEmailEventNameData', ["Quote Request"])),
        set(sf('JcUserEmailEventNameData', 'NEWPASSWORD'), new('JcUserEmailEventNameData', ["New Password"]))]).

    
jmethod('JcUserEmailEventNameData', s, jnew, [l_eventHandlerName],
    [ret(alloc('JcUserEmailEventNameData', jinit_JcUserEmailEventNameData, [l_eventHandlerName], false))]).

jmethod('JcUserEmailEventNameData', i, jinit_JcUserEmailEventNameData, [l_eventHandlerName],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_eventHandlerName), l_eventHandlerName),
        do(send(this, jm_initNextId, [])),
        do(send(sf('JcUserEmailEventNameData', 'userNameEvenNameHashMap'), jm_put, [fld(this, f_eventHandlerName), this]))]).

    
jmethod('JcUserEmailEventNameData', i, jm_initNextId, [],
    [nop,
        set(fld(this, f_eventNameId), sf('JcUserEmailEventNameData', 'nextId')),
        do(pre(sf('JcUserEmailEventNameData', 'nextId'), i, 1))]).

    
jmethod('JcUserEmailEventNameData', i, jm_isEvent, [l_userEmailEventNameString],
    [nop,
        ret(send(sf('JcUserEmailEventNameData', 'userNameEvenNameHashMap'), jm_containsKey, [l_userEmailEventNameString]))]).

    
jmethod('JcUserEmailEventNameData', s, jm_getInstance, [l_userEmailEventNameString],
    [nop,
        local(l_userEmailEventNameData, send(sf('JcUserEmailEventNameData', 'userNameEvenNameHashMap'), jm_get, [l_userEmailEventNameString])),
        if(eq(l_userEmailEventNameData, null), [
            throw(new('JcException', []))], [
            ret(l_userEmailEventNameData)])]).

    
jmethod('JcUserEmailEventNameData', i, jm_toString, [],
    [nop,
        ret(fld(this, f_eventHandlerName))]).

