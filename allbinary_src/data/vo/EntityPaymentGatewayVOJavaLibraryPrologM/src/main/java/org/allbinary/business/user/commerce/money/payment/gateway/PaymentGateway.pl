% Generated Code Do Not Modify

jclass('JcPaymentGateway', 'JObject', ['JcPaymentGatewayInterface'], [f_storeName = null, f_name = null, f_enable = null, f_paymentMethod = null, f_mode = null, f_testProtocol = null, f_testServer = null, f_testPort = null, f_testPath = null, f_serverProtocol = null, f_server = null, f_serverPort = null, f_serverPath = null, f_timeout = null, f_userName = null, f_password = null, f_proxyProtocol = null, f_proxyServer = null, f_proxyPort = null, f_proxyPath = null, f_proxyUserName = null, f_proxyPassword = null, f_proxyTimeout = null, f_special1 = null, f_special2 = null, f_special3 = null, f_special4 = null, f_special5 = null, f_special6 = null, f_special7 = null, f_special8 = null, f_special9 = null, f_lastModified = null, f_timeEntered = null], [], 'org.allbinary.business.user.commerce.money.payment.gateway', class).

jmethod('JcPaymentGateway', s, jclinit, [],
    [nop]).

    
jmethod('JcPaymentGateway', s, jnew, [l_hashMap],
    [ret(alloc('JcPaymentGateway', jinit_JcPaymentGateway, [l_hashMap], false))]).

jmethod('JcPaymentGateway', i, jinit_JcPaymentGateway, [l_hashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        do(send(this, jm_getFormData, [l_hashMap]))]).

    
jmethod('JcPaymentGateway', i, jm_getFormData, [l_hashMap],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_empty, fld(l_stringUtil, f_EMPTY_STRING)),
        set(fld(this, f_storeName), send(l_hashMap, jm_get, [send(fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), jm_toString, [])])),
        set(fld(this, f_name), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, [])])),
        set(fld(this, f_enable), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [send(fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE), jm_toString, [])])])),
        set(fld(this, f_paymentMethod), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [send(sf('JcPaymentData', 'METHOD'), jm_toString, [])])])),
        set(fld(this, f_mode), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'MODE'), jm_toString, [])])])),
        set(fld(this, f_testProtocol), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'TESTPROTOCOL'), jm_toString, [])])])),
        set(fld(this, f_testServer), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'TESTSERVER'), jm_toString, [])])])),
        set(fld(this, f_testPort), send(l_stringUtil, jm_getNonNull, [send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'TESTPORT'), jm_toString, [])])])),
        set(fld(this, f_testPath), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'TESTPATH'), jm_toString, [])])),
        if(eq(fld(this, f_testPath), null), [
            set(fld(this, f_testPath), l_empty)], []),
        set(fld(this, f_serverProtocol), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SERVERPROTOCOL'), jm_toString, [])])),
        if(eq(fld(this, f_serverProtocol), null), [
            set(fld(this, f_serverProtocol), l_empty)], []),
        set(fld(this, f_server), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SERVER'), jm_toString, [])])),
        if(eq(fld(this, f_server), null), [
            set(fld(this, f_server), l_empty)], []),
        set(fld(this, f_serverPort), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SERVERPORT'), jm_toString, [])])),
        if(eq(fld(this, f_serverPort), null), [
            set(fld(this, f_serverPort), l_empty)], []),
        set(fld(this, f_serverPath), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SERVERPATH'), jm_toString, [])])),
        if(eq(fld(this, f_serverPath), null), [
            set(fld(this, f_serverPath), l_empty)], []),
        set(fld(this, f_userName), send(l_hashMap, jm_get, [send(sf('JcUserData', 'USERNAME'), jm_toString, [])])),
        if(eq(fld(this, f_userName), null), [
            set(fld(this, f_userName), l_empty)], []),
        set(fld(this, f_password), send(l_hashMap, jm_get, [send(sf('JcUserData', 'PASSWORD'), jm_toString, [])])),
        if(eq(fld(this, f_password), null), [
            set(fld(this, f_password), l_empty)], []),
        set(fld(this, f_timeout), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'TIMEOUT'), jm_toString, [])])),
        if(eq(fld(this, f_timeout), null), [
            set(fld(this, f_timeout), l_empty)], []),
        set(fld(this, f_proxyProtocol), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'PROXYPROTOCOL'), jm_toString, [])])),
        if(eq(fld(this, f_proxyProtocol), null), [
            set(fld(this, f_proxyProtocol), l_empty)], []),
        set(fld(this, f_proxyServer), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'PROXYSERVER'), jm_toString, [])])),
        if(eq(fld(this, f_proxyServer), null), [
            set(fld(this, f_proxyServer), l_empty)], []),
        set(fld(this, f_proxyPort), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'PROXYPORT'), jm_toString, [])])),
        if(eq(fld(this, f_proxyPort), null), [
            set(fld(this, f_proxyPort), l_empty)], []),
        set(fld(this, f_proxyPath), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'PROXYPATH'), jm_toString, [])])),
        if(eq(fld(this, f_proxyPath), null), [
            set(fld(this, f_proxyPath), l_empty)], []),
        set(fld(this, f_proxyUserName), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'PROXYUSERNAME'), jm_toString, [])])),
        if(eq(fld(this, f_proxyUserName), null), [
            set(fld(this, f_proxyUserName), l_empty)], []),
        set(fld(this, f_proxyPassword), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'PROXYPASSWORD'), jm_toString, [])])),
        if(eq(fld(this, f_proxyPassword), null), [
            set(fld(this, f_proxyPassword), l_empty)], []),
        set(fld(this, f_proxyTimeout), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'PROXYTIMEOUT'), jm_toString, [])])),
        if(eq(fld(this, f_proxyTimeout), null), [
            set(fld(this, f_proxyTimeout), l_empty)], []),
        set(fld(this, f_special1), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL1'), jm_toString, [])])),
        if(eq(fld(this, f_special1), null), [
            set(fld(this, f_special1), l_empty)], []),
        set(fld(this, f_special2), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL2'), jm_toString, [])])),
        if(eq(fld(this, f_special2), null), [
            set(fld(this, f_special2), l_empty)], []),
        set(fld(this, f_special3), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL3'), jm_toString, [])])),
        if(eq(fld(this, f_special3), null), [
            set(fld(this, f_special3), l_empty)], []),
        set(fld(this, f_special4), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL4'), jm_toString, [])])),
        if(eq(fld(this, f_special4), null), [
            set(fld(this, f_special4), l_empty)], []),
        set(fld(this, f_special5), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL5'), jm_toString, [])])),
        if(eq(fld(this, f_special5), null), [
            set(fld(this, f_special5), l_empty)], []),
        set(fld(this, f_special6), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL6'), jm_toString, [])])),
        if(eq(fld(this, f_special6), null), [
            set(fld(this, f_special6), l_empty)], []),
        set(fld(this, f_special7), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL7'), jm_toString, [])])),
        if(eq(fld(this, f_special7), null), [
            set(fld(this, f_special7), l_empty)], []),
        set(fld(this, f_special8), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL8'), jm_toString, [])])),
        if(eq(fld(this, f_special8), null), [
            set(fld(this, f_special8), l_empty)], []),
        set(fld(this, f_special9), send(l_hashMap, jm_get, [send(sf('JcPaymentGatewayData', 'SPECIAL9'), jm_toString, [])])),
        if(eq(fld(this, f_special9), null), [
            set(fld(this, f_special9), l_empty)], []),
        set(fld(this, f_lastModified), send(l_hashMap, jm_get, [send(fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), jm_toString, [])])),
        if(eq(fld(this, f_lastModified), null), [
            set(fld(this, f_lastModified), l_empty)], []),
        set(fld(this, f_timeEntered), send(l_hashMap, jm_get, [send(fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED), jm_toString, [])])),
        if(eq(fld(this, f_timeEntered), null), [
            set(fld(this, f_timeEntered), l_empty)], [])]).

    
jmethod('JcPaymentGateway', i, jm_getStoreName, [],
    [nop,
        ret(fld(this, f_storeName))]).

    
jmethod('JcPaymentGateway', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcPaymentGateway', i, jm_getEnable, [],
    [nop,
        ret(fld(this, f_enable))]).

    
jmethod('JcPaymentGateway', i, jm_getPaymentMethod, [],
    [nop,
        ret(fld(this, f_paymentMethod))]).

    
jmethod('JcPaymentGateway', i, jm_getMode, [],
    [nop,
        ret(fld(this, f_mode))]).

    
jmethod('JcPaymentGateway', i, jm_getTestProtocol, [],
    [nop,
        ret(fld(this, f_testProtocol))]).

    
jmethod('JcPaymentGateway', i, jm_getTestServer, [],
    [nop,
        ret(fld(this, f_testServer))]).

    
jmethod('JcPaymentGateway', i, jm_getTestPort, [],
    [nop,
        ret(fld(this, f_testPort))]).

    
jmethod('JcPaymentGateway', i, jm_getTestPath, [],
    [nop,
        ret(fld(this, f_testPath))]).

    
jmethod('JcPaymentGateway', i, jm_getServerProtocol, [],
    [nop,
        ret(fld(this, f_serverProtocol))]).

    
jmethod('JcPaymentGateway', i, jm_getServer, [],
    [nop,
        ret(fld(this, f_server))]).

    
jmethod('JcPaymentGateway', i, jm_getServerPort, [],
    [nop,
        ret(fld(this, f_serverPort))]).

    
jmethod('JcPaymentGateway', i, jm_getServerPath, [],
    [nop,
        ret(fld(this, f_serverPath))]).

    
jmethod('JcPaymentGateway', i, jm_getUserName, [],
    [nop,
        ret(fld(this, f_userName))]).

    
jmethod('JcPaymentGateway', i, jm_getPassword, [],
    [nop,
        ret(fld(this, f_password))]).

    
jmethod('JcPaymentGateway', i, jm_getProxyProtocol, [],
    [nop,
        ret(fld(this, f_proxyProtocol))]).

    
jmethod('JcPaymentGateway', i, jm_getProxyServer, [],
    [nop,
        ret(fld(this, f_proxyServer))]).

    
jmethod('JcPaymentGateway', i, jm_getProxyPath, [],
    [nop,
        ret(fld(this, f_proxyPath))]).

    
jmethod('JcPaymentGateway', i, jm_getProxyPort, [],
    [nop,
        ret(fld(this, f_proxyPort))]).

    
jmethod('JcPaymentGateway', i, jm_getProxyUserName, [],
    [nop,
        ret(fld(this, f_proxyUserName))]).

    
jmethod('JcPaymentGateway', i, jm_getProxyPassword, [],
    [nop,
        ret(fld(this, f_proxyPassword))]).

    
jmethod('JcPaymentGateway', i, jm_getTimeout, [],
    [nop,
        ret(fld(this, f_timeout))]).

    
jmethod('JcPaymentGateway', i, jm_getProxyTimeout, [],
    [nop,
        ret(fld(this, f_proxyTimeout))]).

    
jmethod('JcPaymentGateway', i, jm_getSpecial1, [],
    [nop,
        ret(fld(this, f_special1))]).

    
jmethod('JcPaymentGateway', i, jm_getSpecial2, [],
    [nop,
        ret(fld(this, f_special2))]).

    
jmethod('JcPaymentGateway', i, jm_getSpecial3, [],
    [nop,
        ret(fld(this, f_special3))]).

    
jmethod('JcPaymentGateway', i, jm_getSpecial4, [],
    [nop,
        ret(fld(this, f_special4))]).

    
jmethod('JcPaymentGateway', i, jm_getSpecial5, [],
    [nop,
        ret(fld(this, f_special5))]).

    
jmethod('JcPaymentGateway', i, jm_getSpecial6, [],
    [nop,
        ret(fld(this, f_special6))]).

    
jmethod('JcPaymentGateway', i, jm_getSpecial7, [],
    [nop,
        ret(fld(this, f_special7))]).

    
jmethod('JcPaymentGateway', i, jm_getSpecial8, [],
    [nop,
        ret(fld(this, f_special8))]).

    
jmethod('JcPaymentGateway', i, jm_getSpecial9, [],
    [nop,
        ret(fld(this, f_special9))]).

    
jmethod('JcPaymentGateway', i, jm_getLastModified, [],
    [nop,
        ret(fld(this, f_lastModified))]).

    
jmethod('JcPaymentGateway', i, jm_getTimeEntered, [],
    [nop,
        ret(fld(this, f_timeEntered))]).

    
jmethod('JcPaymentGateway', i, jm_setEnable, [l_value],
    [nop,
        set(fld(this, f_enable), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setStoreName, [l_value],
    [nop,
        set(fld(this, f_storeName), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setName, [l_value],
    [nop,
        set(fld(this, f_name), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setPaymentMethod, [l_value],
    [nop,
        set(fld(this, f_paymentMethod), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setMode, [l_value],
    [nop,
        set(fld(this, f_mode), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setTestProtocol, [l_value],
    [nop,
        set(fld(this, f_testProtocol), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setTestServer, [l_value],
    [nop,
        set(fld(this, f_testServer), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setTestPort, [l_value],
    [nop,
        set(fld(this, f_testPort), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setTestPath, [l_value],
    [nop,
        set(fld(this, f_testPath), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setServerProtocol, [l_value],
    [nop,
        set(fld(this, f_serverProtocol), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setServer, [l_value],
    [nop,
        set(fld(this, f_server), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setServerPort, [l_value],
    [nop,
        set(fld(this, f_serverPort), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setServerPath, [l_value],
    [nop,
        set(fld(this, f_serverPath), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setTimeout, [l_value],
    [nop,
        set(fld(this, f_timeout), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setUserName, [l_value],
    [nop,
        set(fld(this, f_userName), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setPassword, [l_value],
    [nop,
        set(fld(this, f_password), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setProxyProtocol, [l_value],
    [nop,
        set(fld(this, f_proxyProtocol), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setProxyServer, [l_value],
    [nop,
        set(fld(this, f_proxyServer), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setProxyPort, [l_value],
    [nop,
        set(fld(this, f_proxyPort), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setProxyPath, [l_value],
    [nop,
        set(fld(this, f_proxyPath), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setProxyUserName, [l_value],
    [nop,
        set(fld(this, f_proxyUserName), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setProxyPassword, [l_value],
    [nop,
        set(fld(this, f_proxyPassword), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setProxyTimeout, [l_value],
    [nop,
        set(fld(this, f_proxyTimeout), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setSpecial1, [l_value],
    [nop,
        set(fld(this, f_special1), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setSpecial2, [l_value],
    [nop,
        set(fld(this, f_special2), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setSpecial3, [l_value],
    [nop,
        set(fld(this, f_special3), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setSpecial4, [l_value],
    [nop,
        set(fld(this, f_special4), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setSpecial5, [l_value],
    [nop,
        set(fld(this, f_special5), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setSpecial6, [l_value],
    [nop,
        set(fld(this, f_special6), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setSpecial7, [l_value],
    [nop,
        set(fld(this, f_special7), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setSpecial8, [l_value],
    [nop,
        set(fld(this, f_special8), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setSpecial9, [l_value],
    [nop,
        set(fld(this, f_special9), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setLastModified, [l_value],
    [nop,
        set(fld(this, f_lastModified), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_setTimeEntered, [l_value],
    [nop,
        set(fld(this, f_timeEntered), l_value)]).

    
jmethod('JcPaymentGateway', i, jm_toHashMap, [],
    [nop,
        ret(send(this, jm_toHashMap, [true]))]).

    
jmethod('JcPaymentGateway', i, jm_toHashMap, [l_isEncrypted],
    [nop,
        local(l_paymentGatewayHashMap, send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(l_paymentGatewayHashMap, jm_put, [fld(scall('JcEntryData', jm_getInstance, []), f_ENABLE), fld(this, f_enable)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME), jm_toString, []), fld(this, f_storeName)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'NAME'), jm_toString, []), send(this, jm_getName, [])])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentData', 'METHOD'), jm_toString, []), fld(this, f_paymentMethod)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'MODE'), jm_toString, []), fld(this, f_mode)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'TESTPROTOCOL'), jm_toString, []), fld(this, f_testProtocol)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'TESTSERVER'), jm_toString, []), fld(this, f_testServer)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'TESTPORT'), jm_toString, []), fld(this, f_testPort)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'TESTPATH'), jm_toString, []), fld(this, f_testPath)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SERVERPROTOCOL'), jm_toString, []), fld(this, f_serverProtocol)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SERVER'), jm_toString, []), fld(this, f_server)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SERVERPORT'), jm_toString, []), fld(this, f_serverPort)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SERVERPATH'), jm_toString, []), fld(this, f_serverPath)])),
        if(l_isEncrypted, [
            local(l_superCrypt, new('JcSuperCrypt', [sf('JcPaymentGatewayData', 'CRYPTNUM')])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcUserData', 'USERNAME'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_userName)])])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcUserData', 'PASSWORD'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_password)])]))], [
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcUserData', 'USERNAME'), jm_toString, []), fld(this, f_userName)])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcUserData', 'PASSWORD'), jm_toString, []), fld(this, f_password)]))]),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'TIMEOUT'), jm_toString, []), fld(this, f_timeout)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'PROXYPROTOCOL'), jm_toString, []), fld(this, f_proxyProtocol)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'PROXYSERVER'), jm_toString, []), fld(this, f_proxyServer)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'PROXYPORT'), jm_toString, []), fld(this, f_proxyPort)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'PROXYPATH'), jm_toString, []), fld(this, f_proxyPath)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'PROXYUSERNAME'), jm_toString, []), fld(this, f_proxyUserName)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'PROXYPASSWORD'), jm_toString, []), fld(this, f_proxyPassword)])),
        do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'PROXYTIMEOUT'), jm_toString, []), fld(this, f_proxyTimeout)])),
        if(l_isEncrypted, [
            local(l_superCrypt, new('JcSuperCrypt', [sf('JcPaymentGatewayData', 'CRYPTNUM')])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL1'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_special1)])])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL2'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_special2)])])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL3'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_special3)])])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL4'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_special4)])])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL5'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_special5)])])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL6'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_special6)])])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL7'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_special7)])])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL8'), jm_toString, []), send(l_superCrypt, jm_encrypt, [fld(this, f_special8)])]))], [
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL1'), jm_toString, []), fld(this, f_special1)])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL2'), jm_toString, []), fld(this, f_special2)])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL3'), jm_toString, []), fld(this, f_special3)])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL4'), jm_toString, []), fld(this, f_special4)])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL5'), jm_toString, []), fld(this, f_special5)])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL6'), jm_toString, []), fld(this, f_special6)])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL7'), jm_toString, []), fld(this, f_special7)])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL8'), jm_toString, []), fld(this, f_special8)])),
            do(send(l_paymentGatewayHashMap, jm_put, [send(sf('JcPaymentGatewayData', 'SPECIAL9'), jm_toString, []), fld(this, f_special9)]))]),
        do(send(l_paymentGatewayHashMap, jm_put, [send(fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED), jm_toString, []), fld(this, f_lastModified)])),
        ret(l_paymentGatewayHashMap)]).

    
jmethod('JcPaymentGateway', i, jm_toVector, [],
    [nop,
        ret(send(this, jm_toVector, [true]))]).

    
jmethod('JcPaymentGateway', i, jm_toVector, [l_isEncrypted],
    [nop,
        local(l_updateVector, new('JcBasicArrayListD', [])),
        do(send(l_updateVector, jm_add, [fld(this, f_enable)])),
        do(send(l_updateVector, jm_add, [fld(this, f_storeName)])),
        do(send(l_updateVector, jm_add, [send(this, jm_getName, [])])),
        do(send(l_updateVector, jm_add, [fld(this, f_paymentMethod)])),
        do(send(l_updateVector, jm_add, [fld(this, f_mode)])),
        do(send(l_updateVector, jm_add, [fld(this, f_testProtocol)])),
        do(send(l_updateVector, jm_add, [fld(this, f_testServer)])),
        do(send(l_updateVector, jm_add, [fld(this, f_testPort)])),
        do(send(l_updateVector, jm_add, [fld(this, f_testPath)])),
        do(send(l_updateVector, jm_add, [fld(this, f_serverProtocol)])),
        do(send(l_updateVector, jm_add, [fld(this, f_server)])),
        do(send(l_updateVector, jm_add, [fld(this, f_serverPort)])),
        do(send(l_updateVector, jm_add, [fld(this, f_serverPath)])),
        if(l_isEncrypted, [
            local(l_superCrypt, new('JcSuperCrypt', [sf('JcPaymentGatewayData', 'CRYPTNUM')])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_userName)])])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_password)])]))], [
            do(send(l_updateVector, jm_add, [fld(this, f_userName)])),
            do(send(l_updateVector, jm_add, [fld(this, f_password)]))]),
        do(send(l_updateVector, jm_add, [fld(this, f_timeout)])),
        do(send(l_updateVector, jm_add, [fld(this, f_proxyProtocol)])),
        do(send(l_updateVector, jm_add, [fld(this, f_proxyServer)])),
        do(send(l_updateVector, jm_add, [fld(this, f_proxyPort)])),
        do(send(l_updateVector, jm_add, [fld(this, f_proxyPath)])),
        do(send(l_updateVector, jm_add, [fld(this, f_proxyUserName)])),
        do(send(l_updateVector, jm_add, [fld(this, f_proxyPassword)])),
        do(send(l_updateVector, jm_add, [fld(this, f_proxyTimeout)])),
        if(l_isEncrypted, [
            local(l_superCrypt, new('JcSuperCrypt', [sf('JcPaymentGatewayData', 'CRYPTNUM')])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_special1)])])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_special2)])])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_special3)])])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_special4)])])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_special5)])])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_special6)])])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_special7)])])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_special8)])])),
            do(send(l_updateVector, jm_add, [send(l_superCrypt, jm_encrypt, [fld(this, f_special9)])]))], [
            do(send(l_updateVector, jm_add, [fld(this, f_special1)])),
            do(send(l_updateVector, jm_add, [fld(this, f_special2)])),
            do(send(l_updateVector, jm_add, [fld(this, f_special3)])),
            do(send(l_updateVector, jm_add, [fld(this, f_special4)])),
            do(send(l_updateVector, jm_add, [fld(this, f_special5)])),
            do(send(l_updateVector, jm_add, [fld(this, f_special6)])),
            do(send(l_updateVector, jm_add, [fld(this, f_special7)])),
            do(send(l_updateVector, jm_add, [fld(this, f_special8)])),
            do(send(l_updateVector, jm_add, [fld(this, f_special9)]))]),
        ret(l_updateVector)]).

    
jmethod('JcPaymentGateway', i, jm_getKey, [],
    [nop,
        ret(new('JcPaymentGatewayPrimaryKey', [send(this, jm_getStoreName, []), send(this, jm_getName, [])]))]).

