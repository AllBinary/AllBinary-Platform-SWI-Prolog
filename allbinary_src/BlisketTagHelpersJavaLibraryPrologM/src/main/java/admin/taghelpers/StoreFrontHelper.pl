% Generated Code Do Not Modify

jclass('JcStoreFrontHelper', 'JcTagHelper', [], [f_storeFrontInterface = null, f_currentLocation = null, f_currentHomeLocation = null], [], 'admin.taghelpers', class).

jmethod('JcStoreFrontHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcStoreFrontHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcStoreFrontHelper', jinit_JcStoreFrontHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcStoreFrontHelper', i, jinit_JcStoreFrontHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        local(l_storeName, send(l_hashMap, jm_get, [fld(scall('JcStoreFrontData', jm_getInstance, []), f_NAME)])),
        if(ne(l_storeName, null), [
            set(fld(this, f_storeFrontInterface), scall('JcStoreFrontFactory', jm_getInstance, [l_storeName])),
            set(fld(this, f_currentLocation), send(new('JcReplace', [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE), "%20"]), jm_all, [cat(str(send(fld(this, f_storeFrontInterface), jm_getCurrentHostName, [])), str(send(fld(this, f_storeFrontInterface), jm_getCurrentHostNamePath, [])))])),
            set(fld(this, f_currentHomeLocation), send(new('JcReplace', [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE), "%20"]), jm_all, [cat(str(send(fld(this, f_storeFrontInterface), jm_getCurrentHomeHostName, [])), str(send(fld(this, f_storeFrontInterface), jm_getCurrentHomeHostNamePath, [])))]))], [
            local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
            set(fld(this, f_storeFrontInterface), new('JcStoreFront', [])),
            set(fld(this, f_currentLocation), fld(l_stringUtil, f_EMPTY_STRING)),
            set(fld(this, f_currentHomeLocation), fld(l_stringUtil, f_EMPTY_STRING))])]).

    
jmethod('JcStoreFrontHelper', i, jm_getCurrentLocation, [],
    [nop,
        ret(fld(this, f_currentLocation))]).

    
jmethod('JcStoreFrontHelper', i, jm_getCurrentHomeLocation, [],
    [nop,
        ret(fld(this, f_currentHomeLocation))]).

