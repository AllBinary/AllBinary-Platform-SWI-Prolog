% Generated Code Do Not Modify

jclass('JcBasicStoreFront', 'JObject', ['JcBasicStoreFrontInterface'], [f_name = null, f_userName = null, f_basketName = null, f_homeHostName = null, f_homeHostNamePath = null, f_hostName = null, f_hostNamePath = null, f_testHomeHostName = null, f_testHomeHostNamePath = null, f_testHostName = null, f_testHostNamePath = null, f_imagePath = null, f_staticPath = null, f_categoryPath = null, f_inventoryControl = null, f_subStores = null, f_tagLocation = null, f_packageLocation = null, f_ftp = null, f_ftpPath = null, f_ftpUserName = null, f_ftpPassword = null, f_testFtp = null, f_testFtpPath = null, f_testFtpUserName = null, f_testFtpPassword = null, f_timeCreated = null, f_lastModified = null], [], 'org.allbinary.business.context.modules.storefronts', class).

jmethod('JcBasicStoreFront', s, jclinit, [],
    [nop]).

    
jmethod('JcBasicStoreFront', s, jnew, [],
    [ret(alloc('JcBasicStoreFront', jinit_JcBasicStoreFront, [], false))]).

jmethod('JcBasicStoreFront', i, jinit_JcBasicStoreFront, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcBasicStoreFront', s, jnew, [l_storeHashMap],
    [ret(alloc('JcBasicStoreFront', jinit_JcBasicStoreFront, [l_storeHashMap], false))]).

jmethod('JcBasicStoreFront', i, jinit_JcBasicStoreFront, [l_storeHashMap],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        local(l_storeFrontData, scall('JcStoreFrontData', jm_getInstance, [])),
        set(fld(this, f_name), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_NAME)])),
        set(fld(this, f_userName), send(l_storeHashMap, jm_get, [sf('JcUserData', 'USERNAME')])),
        set(fld(this, f_basketName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_NAME)])),
        set(fld(this, f_homeHostName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_HOMEHOSTNAME)])),
        set(fld(this, f_homeHostNamePath), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_HOMEHOSTNAMEPATH)])),
        set(fld(this, f_hostName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_HOSTNAME)])),
        set(fld(this, f_hostNamePath), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_HOSTNAMEPATH)])),
        set(fld(this, f_testHomeHostName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTHOMEHOSTNAME)])),
        set(fld(this, f_testHomeHostNamePath), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTHOMEHOSTNAMEPATH)])),
        set(fld(this, f_testHostName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTHOSTNAME)])),
        set(fld(this, f_testHostNamePath), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTHOSTNAMEPATH)])),
        set(fld(this, f_imagePath), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_IMAGEPATH)])),
        set(fld(this, f_staticPath), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_STATICPATH)])),
        set(fld(this, f_categoryPath), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_CATEGORYPATH)])),
        set(fld(this, f_inventoryControl), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_INVENTORYCONTROL)])),
        set(fld(this, f_subStores), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_SUBSTORES)])),
        set(fld(this, f_tagLocation), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TAGLOCATION)])),
        set(fld(this, f_packageLocation), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_PACKAGELOCATION)])),
        set(fld(this, f_ftp), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_FTP)])),
        set(fld(this, f_ftpPath), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_FTPPATH)])),
        set(fld(this, f_ftpUserName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_FTPUSERNAME)])),
        set(fld(this, f_ftpPassword), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_FTPPASSWORD)])),
        set(fld(this, f_testFtp), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTFTP)])),
        set(fld(this, f_testFtpPath), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTFTPPATH)])),
        set(fld(this, f_testFtpUserName), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTFTPUSERNAME)])),
        set(fld(this, f_testFtpPassword), send(l_storeHashMap, jm_get, [fld(l_storeFrontData, f_TESTFTPPASSWORD)])),
        set(fld(this, f_timeCreated), send(l_storeHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_TIMECREATED)])),
        set(fld(this, f_lastModified), send(l_storeHashMap, jm_get, [fld(scall('JcEntryData', jm_getInstance, []), f_LASTMODIFIED)]))]).

    
jmethod('JcBasicStoreFront', i, jm_getTestHtmlPath, [],
    [nop,
        ret(bin(i, add, scall('JcURLGLOBALS', jm_getTestHtmlPath, []), send(this, jm_getCurrentHostNamePath, [])))]).

    
jmethod('JcBasicStoreFront', i, jm_getCurrentHostName, [],
    [nop,
        local(l_location, null),
        if(scall('JcURLGLOBALS', jm_isTestingMode, []), [
            set(l_location, send(this, jm_getTestHostName, []))], [
            set(l_location, send(this, jm_getHostName, []))]),
        ret(l_location)]).

    
jmethod('JcBasicStoreFront', i, jm_getCurrentHostNamePath, [],
    [nop,
        local(l_location, null),
        if(scall('JcURLGLOBALS', jm_isTestingMode, []), [
            set(l_location, send(this, jm_getTestHostNamePath, []))], [
            set(l_location, send(this, jm_getHostNamePath, []))]),
        ret(l_location)]).

    
jmethod('JcBasicStoreFront', i, jm_getCurrentHomeHostName, [],
    [nop,
        local(l_location, null),
        if(scall('JcURLGLOBALS', jm_isTestingMode, []), [
            set(l_location, send(this, jm_getTestHomeHostName, []))], [
            set(l_location, send(this, jm_getHomeHostName, []))]),
        ret(l_location)]).

    
jmethod('JcBasicStoreFront', i, jm_getCurrentHomeHostNamePath, [],
    [nop,
        local(l_location, null),
        if(scall('JcURLGLOBALS', jm_isTestingMode, []), [
            set(l_location, send(this, jm_getTestHomeHostNamePath, []))], [
            set(l_location, send(this, jm_getHomeHostNamePath, []))]),
        ret(l_location)]).

    
jmethod('JcBasicStoreFront', i, jm_getName, [],
    [nop,
        ret(fld(this, f_name))]).

    
jmethod('JcBasicStoreFront', i, jm_getUserName, [],
    [nop,
        ret(fld(this, f_userName))]).

    
jmethod('JcBasicStoreFront', i, jm_getBasketName, [],
    [nop,
        ret(fld(this, f_basketName))]).

    
jmethod('JcBasicStoreFront', i, jm_getHomeHostName, [],
    [nop,
        ret(fld(this, f_homeHostName))]).

    
jmethod('JcBasicStoreFront', i, jm_getHomeHostNamePath, [],
    [nop,
        ret(fld(this, f_homeHostNamePath))]).

    
jmethod('JcBasicStoreFront', i, jm_getHostName, [],
    [nop,
        ret(fld(this, f_hostName))]).

    
jmethod('JcBasicStoreFront', i, jm_getHostNamePath, [],
    [nop,
        ret(fld(this, f_hostNamePath))]).

    
jmethod('JcBasicStoreFront', i, jm_getTestHomeHostName, [],
    [nop,
        ret(fld(this, f_testHomeHostName))]).

    
jmethod('JcBasicStoreFront', i, jm_getTestHomeHostNamePath, [],
    [nop,
        ret(fld(this, f_testHomeHostNamePath))]).

    
jmethod('JcBasicStoreFront', i, jm_getTestHostName, [],
    [nop,
        ret(fld(this, f_testHostName))]).

    
jmethod('JcBasicStoreFront', i, jm_getTestHostNamePath, [],
    [nop,
        ret(fld(this, f_testHostNamePath))]).

    
jmethod('JcBasicStoreFront', i, jm_getStaticPath, [],
    [nop,
        ret(fld(this, f_staticPath))]).

    
jmethod('JcBasicStoreFront', i, jm_getCategoryPath, [],
    [nop,
        ret(fld(this, f_categoryPath))]).

    
jmethod('JcBasicStoreFront', i, jm_getInventoryControl, [],
    [nop,
        ret(fld(this, f_inventoryControl))]).

    
jmethod('JcBasicStoreFront', i, jm_getSubStores, [],
    [nop,
        try([
            local(l_tokenizer, new('JcTokenizer', [fld(scall('JcCommonSeps', jm_getInstance, []), f_SEMICOLON)])),
            local(l_subStoreVector, send(l_tokenizer, jm_getTokensFromString, [fld(this, f_subStores), new('JcBasicArrayListD', [])])),
            ret(l_subStoreVector)], [c(['JcException'], l_e, [
            throw(l_e)])], none)]).

    
jmethod('JcBasicStoreFront', i, jm_getTagLocation, [],
    [nop,
        ret(fld(this, f_tagLocation))]).

    
jmethod('JcBasicStoreFront', i, jm_getPackageLocation, [],
    [nop,
        ret(fld(this, f_packageLocation))]).

    
jmethod('JcBasicStoreFront', i, jm_getFtp, [],
    [nop,
        ret(fld(this, f_ftp))]).

    
jmethod('JcBasicStoreFront', i, jm_getFtpUserName, [],
    [nop,
        ret(fld(this, f_ftpUserName))]).

    
jmethod('JcBasicStoreFront', i, jm_getFtpPassword, [],
    [nop,
        ret(fld(this, f_ftpPassword))]).

    
jmethod('JcBasicStoreFront', i, jm_getTestFtp, [],
    [nop,
        ret(fld(this, f_testFtp))]).

    
jmethod('JcBasicStoreFront', i, jm_getTestFtpUserName, [],
    [nop,
        ret(fld(this, f_testFtpUserName))]).

    
jmethod('JcBasicStoreFront', i, jm_getTestFtpPassword, [],
    [nop,
        ret(fld(this, f_testFtpPassword))]).

    
jmethod('JcBasicStoreFront', i, jm_getFtpPath, [],
    [nop,
        ret(fld(this, f_ftpPath))]).

    
jmethod('JcBasicStoreFront', i, jm_getTestFtpPath, [],
    [nop,
        ret(fld(this, f_testFtpPath))]).

    
jmethod('JcBasicStoreFront', i, jm_getTimeCreated, [],
    [nop,
        ret(fld(this, f_timeCreated))]).

    
jmethod('JcBasicStoreFront', i, jm_getLastModified, [],
    [nop,
        ret(fld(this, f_lastModified))]).

