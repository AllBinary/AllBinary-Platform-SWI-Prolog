% Generated Code Do Not Modify

jclass('JcSearchRequest', 'JcAbContext', [], [f_xslFile = null, f_pageName = null, f_contentType = null, f_searchParams = null, f_storeFront = null], [], 'org.allbinary.logic.control.search', class).

jmethod('JcSearchRequest', s, jclinit, [],
    [nop,
        do(scall('JcAbContext', jclinit, []))]).

    
jmethod('JcSearchRequest', s, jnew, [l_storeFront, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext],
    [ret(alloc('JcSearchRequest', jinit_JcSearchRequest, [l_storeFront, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext], false))]).

jmethod('JcSearchRequest', i, jinit_JcSearchRequest, [l_storeFront, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcAbContext', jinit_JcAbContext, [l_propertiesHashMap, l_pageContext])),
        set(fld(this, f_storeFront), l_storeFront),
        set(fld(this, f_searchParams), l_searchParams),
        set(fld(this, f_xslFile), l_xslFile),
        set(fld(this, f_pageName), fld(this, f_pageName)),
        set(fld(this, f_contentType), l_contentType)]).

    
jmethod('JcSearchRequest', i, jm_setStoreFront, [l_storeFront],
    [nop,
        set(fld(this, f_storeFront), l_storeFront)]).

    
jmethod('JcSearchRequest', i, jm_setParams, [l_searchParams],
    [nop,
        set(fld(this, f_searchParams), l_searchParams)]).

    
jmethod('JcSearchRequest', i, jm_setXslFile, [l_value],
    [nop,
        set(fld(this, f_xslFile), l_value)]).

    
jmethod('JcSearchRequest', i, jm_setFileBaseName, [l_value],
    [nop,
        set(fld(this, f_pageName), l_value)]).

    
jmethod('JcSearchRequest', i, jm_setContentType, [l_value],
    [nop,
        set(fld(this, f_contentType), l_value)]).

    
jmethod('JcSearchRequest', i, jm_getStoreFront, [],
    [nop,
        ret(fld(this, f_storeFront))]).

    
jmethod('JcSearchRequest', i, jm_getParams, [],
    [nop,
        ret(fld(this, f_searchParams))]).

    
jmethod('JcSearchRequest', i, jm_getXslFile, [],
    [nop,
        ret(fld(this, f_xslFile))]).

    
jmethod('JcSearchRequest', i, jm_getFileBaseName, [],
    [nop,
        ret(fld(this, f_pageName))]).

    
jmethod('JcSearchRequest', i, jm_getContentType, [],
    [nop,
        ret(fld(this, f_contentType))]).

    
jmethod('JcSearchRequest', i, jm_getFileBaseNameNode, [l_document],
    [nop,
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcSearchData', 'FILENAME'), send(this, jm_getFileBaseName, [])]))]).

