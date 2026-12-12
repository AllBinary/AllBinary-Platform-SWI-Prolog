% Generated Code Do Not Modify

jclass('JcImageCacheBase', 'JObject', [], [f_logUtil = null, f_imageFactory = null, f_hashtable = null, f_SIZE = 0, f_widths = null, f_heights = null, f_listOfList = null, f_availableListOfList = null, f_volume = 0, f_nextIndex = 0], [], 'org.allbinary.image', class).

jmethod('JcImageCacheBase', s, jclinit, [],
    [nop]).

    
jmethod('JcImageCacheBase', s, jnew, [],
    [ret(alloc('JcImageCacheBase', jinit_JcImageCacheBase, [], false))]).

jmethod('JcImageCacheBase', i, jinit_JcImageCacheBase, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_imageFactory), scall('JcImageFactory', jm_getInstance, [])),
        set(fld(this, f_hashtable), send(scall('JcStdUtil', jm_getInstance, []), jm_createHashtable, [])),
        set(fld(this, f_SIZE), 128),
        set(fld(this, f_widths), newarr([fld(this, f_SIZE)], 0)),
        set(fld(this, f_heights), newarr([fld(this, f_SIZE)], 0)),
        set(fld(this, f_listOfList), newarr([fld(this, f_SIZE)], null)),
        set(fld(this, f_availableListOfList), newarr([fld(this, f_SIZE)], null)),
        set(fld(this, f_volume), 0),
        set(fld(this, f_nextIndex), 0),
        for([local(l_index, bin(i, sub, alen(fld(this, f_listOfList)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_listOfList), l_index), new('JcBasicArrayListD', []))]),
        for([local(l_index, bin(i, sub, alen(fld(this, f_availableListOfList)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            set(idx(fld(this, f_availableListOfList), l_index), new('JcBasicArrayListD', []))])]).

    
jmethod('JcImageCacheBase', i, jm_getImage, [l_resourceId],
    [nop,
        local(l_imageCanBeNull, send(fld(this, f_hashtable), jm_get, [l_resourceId])),
        if(eq(l_imageCanBeNull, null), [
            ret(sf('JcNullImage', 'NULL_IMAGE'))], []),
        ret(l_imageCanBeNull)]).

    
jmethod('JcImageCacheBase', i, jm_releaseAll, [],
    [nop,
        for([local(l_index, bin(i, sub, alen(fld(this, f_listOfList)), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            do(send(idx(fld(this, f_availableListOfList), l_index), jm_clear, [])),
            do(send(idx(fld(this, f_availableListOfList), l_index), jm_addAllList, [idx(fld(this, f_listOfList), l_index)]))]),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["ImageCache: "]), jm_append, [send(this, jm_toString, [])]), jm_toString, []), this, "releaseAll"]))]).

    
jmethod('JcImageCacheBase', i, jm_getIndexWH, [l_width, l_height],
    [nop,
        local(l_foundIndex, neg(i, 1)),
        local(l_size, alen(fld(this, f_widths))),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(and(eq(idx(fld(this, f_widths), l_index), l_width), eq(idx(fld(this, f_heights), l_index), l_height)), [
                set(l_foundIndex, l_index),
                ret(l_foundIndex)], [])]),
        ret(l_foundIndex)]).

    
jmethod('JcImageCacheBase', i, jm_getFromAvailable, [l_foundIndex, l_width, l_height],
    [nop,
        if(ne(l_foundIndex, neg(i, 1)), [
            if(cmp(gt, send(idx(fld(this, f_availableListOfList), l_foundIndex), jm_size, []), 0), [
                local(l_list, idx(fld(this, f_availableListOfList), l_foundIndex)),
                ret(send(l_list, jm_removeAt, [bin(i, sub, send(l_list, jm_size, []), 1)]))], [])], []),
        ret(sf('JcNullImage', 'NULL_IMAGE'))]).

    
jmethod('JcImageCacheBase', i, jm_get, [l_caller, l_width, l_height],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcImageCacheBase', i, jm_getWithKey, [l_key],
    [nop,
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcImageCacheBase', i, jm_createImage, [l_caller, l_width, l_height],
    [nop,
        ret(send(fld(this, f_imageFactory), jm_createImage, [l_caller, l_width, l_height]))]).

    
jmethod('JcImageCacheBase', i, jm_createImageFromInputStream, [l_key, l_inputStream],
    [nop,
        ret(send(fld(this, f_imageFactory), jm_createImageFromInputStream, [l_key, l_inputStream]))]).

    
jmethod('JcImageCacheBase', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        for([local(l_index, bin(i, sub, fld(this, f_nextIndex), 1))], cmp(ge, l_index, 0), [do(pre(l_index, i, -1))], [
            local(l_width, idx(fld(this, f_widths), l_index)),
            local(l_height, idx(fld(this, f_heights), l_index)),
            local(l_total, send(idx(fld(this, f_listOfList), l_index), jm_size, [])),
            local(l_totalAvailable, send(idx(fld(this, f_availableListOfList), l_index), jm_size, [])),
            do(send(l_stringBuffer, jm_append, [" w: "])),
            do(send(l_stringBuffer, jm_appendint, [l_width])),
            do(send(l_stringBuffer, jm_append, [" h: "])),
            do(send(l_stringBuffer, jm_appendint, [l_height])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_SPACE)])),
            do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonLabels', jm_getInstance, []), f_TOTAL_LABEL)])),
            do(send(l_stringBuffer, jm_appendint, [l_total])),
            do(send(l_stringBuffer, jm_append, [" available: "])),
            do(send(l_stringBuffer, jm_appendint, [l_totalAvailable]))]),
        ret(send(l_stringBuffer, jm_toString, []))]).

    
jmethod('JcImageCacheBase', i, jm_getHashtableP, [],
    [nop,
        ret(fld(this, f_hashtable))]).

    
jmethod('JcImageCacheBase', i, jm_init, [l_image],
    [nop]).

    
jmethod('JcImageCacheBase', i, jm_initProgress, [],
    [nop]).

