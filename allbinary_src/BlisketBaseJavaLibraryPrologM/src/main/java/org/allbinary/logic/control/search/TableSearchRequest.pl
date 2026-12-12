% Generated Code Do Not Modify

jclass('JcTableSearchRequest', 'JObject', [], [f_xslFile = null, f_pageName = null, f_contentType = null, f_keywords = null, f_searchParams = null], [], 'org.allbinary.logic.control.search', class).

jmethod('JcTableSearchRequest', s, jclinit, [],
    [nop]).

    
jmethod('JcTableSearchRequest', s, jnew, [l_keywords, l_searchParams, l_xslFile, l_contentType],
    [ret(alloc('JcTableSearchRequest', jinit_JcTableSearchRequest, [l_keywords, l_searchParams, l_xslFile, l_contentType], false))]).

jmethod('JcTableSearchRequest', i, jinit_JcTableSearchRequest, [l_keywords, l_searchParams, l_xslFile, l_contentType],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_keywords), l_keywords),
        set(fld(this, f_searchParams), l_searchParams),
        set(fld(this, f_xslFile), l_xslFile),
        set(fld(this, f_pageName), fld(this, f_pageName)),
        set(fld(this, f_contentType), l_contentType)]).

    
jmethod('JcTableSearchRequest', i, jm_setKeywords, [l_value],
    [nop,
        set(fld(this, f_keywords), l_value)]).

    
jmethod('JcTableSearchRequest', i, jm_setParams, [l_searchParams],
    [nop,
        set(fld(this, f_searchParams), l_searchParams)]).

    
jmethod('JcTableSearchRequest', i, jm_setXslFile, [l_value],
    [nop,
        set(fld(this, f_xslFile), l_value)]).

    
jmethod('JcTableSearchRequest', i, jm_setFileBaseName, [l_value],
    [nop,
        set(fld(this, f_pageName), l_value)]).

    
jmethod('JcTableSearchRequest', i, jm_setContentType, [l_value],
    [nop,
        set(fld(this, f_contentType), l_value)]).

    
jmethod('JcTableSearchRequest', i, jm_getKeywords, [],
    [nop,
        ret(fld(this, f_keywords))]).

    
jmethod('JcTableSearchRequest', i, jm_getParams, [],
    [nop,
        ret(fld(this, f_searchParams))]).

    
jmethod('JcTableSearchRequest', i, jm_getXslFile, [],
    [nop,
        local(l_path, cat(str(cat(str(scall('JcURLGLOBALS', jm_getMainPath, [])), str(fld(scall('JcFREEBLISKET_PATH_GLOBALS', jm_getInstance, []), f_XSLPATH)))), str(fld(this, f_xslFile)))),
        ret(l_path)]).

    
jmethod('JcTableSearchRequest', i, jm_getFileBaseName, [],
    [nop,
        ret(fld(this, f_pageName))]).

    
jmethod('JcTableSearchRequest', i, jm_getContentType, [],
    [nop,
        ret(fld(this, f_contentType))]).

    
jmethod('JcTableSearchRequest', i, jm_getFileBaseNameNode, [l_document],
    [nop,
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcSearchData', 'FILENAME'), send(this, jm_getFileBaseName, [])]))]).

