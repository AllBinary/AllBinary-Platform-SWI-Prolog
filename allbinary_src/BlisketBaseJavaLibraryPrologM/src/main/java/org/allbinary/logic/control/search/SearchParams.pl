% Generated Code Do Not Modify

jclass('JcSearchParams', 'JObject', [], [f_columnsAndSearchValues = null, f_order = null, f_sortBy = null, f_listLength = null, f_startPage = null, f_endPage = null], [], 'org.allbinary.logic.control.search', class).

jmethod('JcSearchParams', s, jclinit, [],
    [nop]).

    
jmethod('JcSearchParams', s, jnew, [l_request],
    [ret(alloc('JcSearchParams', jinit_JcSearchParams, [l_request], false))]).

jmethod('JcSearchParams', i, jinit_JcSearchParams, [l_request],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_columnsAndSearchValues), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashMap, [])),
        do(send(this, jm_setLength, [send(l_request, jm_getParameter, [sf('JcSearchData', 'LENGTH')])])),
        do(send(this, jm_setOrder, [send(l_request, jm_getParameter, [sf('JcSearchData', 'ORDER')])])),
        local(l_page, send(l_request, jm_getParameter, [sf('JcSearchData', 'PAGE')])),
        do(send(this, jm_setStartPage, [l_page])),
        do(send(this, jm_setEndPage, [l_page])),
        do(send(this, jm_setSortBy, [send(l_request, jm_getParameter, [sf('JcSearchData', 'SORTBY')])])),
        local(l_index, 0),
        local(l_columnName, send(l_request, jm_getParameter, [cat(str(sf('JcSearchData', 'COLUMNNAME')), str("[0]"))])),
        local(l_columnValue, send(l_request, jm_getParameter, [cat(str(sf('JcSearchData', 'COLUMNVALUE')), str("[0]"))])),
        while(ne(l_columnName, null), [
            do(send(this, jm_add, [l_columnName, l_columnValue])),
            do(pre(l_index, i, 1)),
            set(l_columnName, send(l_request, jm_getParameter, [cat(str(cat(str(cat(str(sf('JcSearchData', 'COLUMNNAME')), str("["))), str(l_index))), str("]"))])),
            set(l_columnValue, send(l_request, jm_getParameter, [cat(str(cat(str(cat(str(sf('JcSearchData', 'COLUMNVALUE')), str("["))), str(l_index))), str("]"))]))])]).

    
jmethod('JcSearchParams', i, jm_add, [l_column, l_value],
    [nop,
        do(send(fld(this, f_columnsAndSearchValues), jm_put, [l_column, l_value]))]).

    
jmethod('JcSearchParams', i, jm_setOrder, [l_value],
    [nop,
        set(fld(this, f_order), l_value)]).

    
jmethod('JcSearchParams', i, jm_setSortBy, [l_value],
    [nop,
        set(fld(this, f_sortBy), l_value)]).

    
jmethod('JcSearchParams', i, jm_setLength, [l_value],
    [nop,
        set(fld(this, f_listLength), l_value)]).

    
jmethod('JcSearchParams', i, jm_setStartPage, [l_value],
    [nop,
        set(fld(this, f_startPage), l_value)]).

    
jmethod('JcSearchParams', i, jm_setEndPage, [l_value],
    [nop,
        set(fld(this, f_endPage), l_value)]).

    
jmethod('JcSearchParams', i, jm_get, [],
    [nop,
        ret(fld(this, f_columnsAndSearchValues))]).

    
jmethod('JcSearchParams', i, jm_getOrder, [],
    [nop,
        ret(fld(this, f_order))]).

    
jmethod('JcSearchParams', i, jm_getSortBy, [],
    [nop,
        ret(fld(this, f_sortBy))]).

    
jmethod('JcSearchParams', i, jm_getLength, [],
    [nop,
        ret(fld(this, f_listLength))]).

    
jmethod('JcSearchParams', i, jm_getLengthInt, [],
    [nop,
        if(ne(fld(this, f_listLength), null), [
            ret(fld(this, f_listLength))], [
            ret(0)])]).

    
jmethod('JcSearchParams', i, jm_getStartPage, [],
    [nop,
        ret(fld(this, f_startPage))]).

    
jmethod('JcSearchParams', i, jm_getEndPage, [],
    [nop,
        ret(fld(this, f_endPage))]).

    
jmethod('JcSearchParams', i, jm_getStartPageInt, [],
    [nop,
        if(ne(fld(this, f_startPage), null), [
            ret(fld(this, f_startPage))], [
            ret(0)])]).

    
jmethod('JcSearchParams', i, jm_getEndPageInt, [],
    [nop,
        if(ne(fld(this, f_endPage), null), [
            ret(fld(this, f_endPage))], [
            ret(0)])]).

    
jmethod('JcSearchParams', i, jm_getParamsNode, [l_document],
    [nop,
        local(l_paramsNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcSearchData', 'PARAMS'), sf('JcSearchData', 'PARAMS')])),
        do(send(l_paramsNode, jm_appendChild, [send(this, jm_getFieldsNode, [l_document])])),
        do(send(l_paramsNode, jm_appendChild, [send(this, jm_getOrderNode, [l_document])])),
        do(send(l_paramsNode, jm_appendChild, [send(this, jm_getSortByNode, [l_document])])),
        do(send(l_paramsNode, jm_appendChild, [send(this, jm_getLengthNode, [l_document])])),
        ret(l_paramsNode)]).

    
jmethod('JcSearchParams', i, jm_getFieldsNode, [l_document],
    [nop,
        local(l_fieldsNode, scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcSearchData', 'FIELDS'), send(send(fld(this, f_columnsAndSearchValues), jm_size, []), jm_toString, [])])),
        local(l_set, send(fld(this, f_columnsAndSearchValues), jm_keySet, [])),
        local(l_searchValueArray, send(l_set, jm_toArray, [])),
        local(l_size, alen(l_searchValueArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            local(l_key, idx(l_searchValueArray, l_index)),
            local(l_searchValue, send(fld(this, f_columnsAndSearchValues), jm_get, [l_key])),
            do(send(l_fieldsNode, jm_appendChild, [scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcSearchData', 'FIELD'), l_key, scall('JcToDomHelper', jm_convertNull, [l_searchValue])])]))]),
        ret(l_fieldsNode)]).

    
jmethod('JcSearchParams', i, jm_getOrderNode, [l_document],
    [nop,
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcSearchData', 'ORDER'), scall('JcToDomHelper', jm_convertNull, [send(this, jm_getOrder, [])])]))]).

    
jmethod('JcSearchParams', i, jm_getSortByNode, [l_document],
    [nop,
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcSearchData', 'SORTBY'), scall('JcToDomHelper', jm_convertNull, [send(this, jm_getSortBy, [])])]))]).

    
jmethod('JcSearchParams', i, jm_getLengthNode, [l_document],
    [nop,
        ret(scall('JcModDomHelper', jm_createNameValueNodes, [l_document, sf('JcSearchData', 'LENGTH'), scall('JcToDomHelper', jm_convertNull, [send(this, jm_getLength, [])])]))]).

