% Generated Code Do Not Modify

jclass('JcImageCache', 'JcImageCacheBase', [], [f_commonStrings = null, f_tsUtil = null], ['NULL_IMAGE_CACHE' = null], 'org.allbinary.image', class).

jmethod('JcImageCache', s, jclinit, [],
    [nop,
        do(scall('JcImageCacheBase', jclinit, [])),
        set(sf('JcImageCache', 'NULL_IMAGE_CACHE'), new('JcImageCache', []))]).

    
jmethod('JcImageCache', s, jnew, [],
    [ret(alloc('JcImageCache', jinit_JcImageCache, [], false))]).

jmethod('JcImageCache', i, jinit_JcImageCache, [],
    [nop,
        do(nv(this, 'JcImageCacheBase', jinit_JcImageCacheBase, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_tsUtil), scall('JcTsUtil', jm_getInstance, []))]).

    
jmethod('JcImageCache', i, jm_addListener, [l_renderer],
    [nop]).

    
jmethod('JcImageCache', i, jm_getIndex, [l_key],
    [nop,
        local(l_gdResources, scall('JcGDResources', jm_getInstance, [])),
        local(l_resourceStringArray, fld(l_gdResources, f_resourceStringArray)),
        local(l_size, alen(l_resourceStringArray)),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            if(eq(idx(l_resourceStringArray, l_index), l_key), [
                ret(l_index)], [])]),
        do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["unable to find key: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_key])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_RUN)])),
        throw(new('JcRuntimeException', []))]).

    
jmethod('JcImageCache', i, jm_get, [l_caller, l_width, l_height],
    [nop,
        local(l_foundIndex, send(this, jm_getIndexWH, [l_width, l_height])),
        local(l_image, send(this, jm_getFromAvailable, [l_foundIndex, l_width, l_height])),
        if(eq(l_image, sf('JcNullImage', 'NULL_IMAGE')), [
            set(fld(this, f_volume), bin(i, add, fld(this, f_volume), bin(i, mul, l_width, l_height))),
            if(cmp(gt, fld(this, f_volume), 32000), [
                do(send(fld(this, f_tsUtil), jm_gc, [])),
                set(fld(this, f_volume), 0)], []),
            set(l_image, send(this, jm_createImage, [l_caller, l_width, l_height])),
            local(l_widths, fld(this, f_widths)),
            if(cmp(gt, fld(this, f_nextIndex), bin(i, sub, alen(l_widths), 1)), [
                if(eq(l_foundIndex, neg(i, 1)), [
                    set(l_foundIndex, fld(this, f_nextIndex)),
                    set(idx(l_widths, fld(this, f_nextIndex)), l_width),
                    set(idx(fld(this, f_heights), fld(this, f_nextIndex)), l_height),
                    do(pre(fld(this, f_nextIndex), i, 1))], []),
                do(send(idx(fld(this, f_listOfList), l_foundIndex), jm_add, [l_image]))], [])], []),
        ret(l_image)]).

    
jmethod('JcImageCache', i, jm_getWithKey, [l_key],
    [nop,
        local(l_image, send(this, jm_getImage, [l_key])),
        if(eq(l_image, sf('JcNullImage', 'NULL_IMAGE')), [
            local(l_resourceUtil, scall('JcResourceUtil', jm_getInstance, [])),
            local(l_resourceInputStream, send(l_resourceUtil, jm_getResourceAsStream, [l_key])),
            if(eq(l_resourceInputStream, null), [
                throw(new('JcRuntimeException', [send(send(send(new('JcStringMaker', []), jm_append, ["Image resource is not available for key: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_key])]), jm_toString, [])]))], []),
            try([
                set(l_image, send(this, jm_createImageFromInputStream, [l_key, l_resourceInputStream]))], [c(['JcException'], l_e, [
                do(send(fld(this, f_logUtil), jm_put, ["Exception: Trying Again After GC", this, fld(fld(this, f_commonStrings), f_GET), l_e])),
                do(send(fld(this, f_logUtil), jm_putF, [send(send(send(new('JcStringMaker', []), jm_append, ["InputStream: "]), jm_append, [send(scall('JcStringUtil', jm_getInstance, []), jm_toString, [l_resourceInputStream])]), jm_toString, []), this, fld(fld(this, f_commonStrings), f_GET)])),
                do(send(fld(this, f_tsUtil), jm_gc, [])),
                do(send(fld(this, f_tsUtil), jm_gc, [])),
                do(send(fld(this, f_logUtil), jm_putF, [scall('JcMemory', jm_getInfo, []), this, fld(fld(this, f_commonStrings), f_GET)])),
                do(scall('JcThread', jm_sleep, [100])),
                set(l_image, send(this, jm_createImageFromInputStream, [l_key, l_resourceInputStream]))])], none),
            if(scall('JcJ2MEUtil', jm_isHTML, []), [], [
                do(send(l_resourceInputStream, jm_close, []))]),
            do(send(fld(this, f_hashtable), jm_put, [l_key, l_image]))], []),
        ret(l_image)]).

    
jmethod('JcImageCache', i, jm_loadImageForAnimation, [],
    [nop]).

    
jmethod('JcImageCache', i, jm_progressEnded, [],
    [nop]).

    
jmethod('JcImageCache', i, jm_runTask, [],
    [nop]).

    
jmethod('JcImageCache', i, jm_isLazy, [],
    [nop,
        ret(false)]).

