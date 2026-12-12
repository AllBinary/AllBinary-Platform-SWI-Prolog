% Generated Code Do Not Modify

jclass('JcAdvertisements', 'JObject', [], [f_bannerList = null, f_pageList = null, f_myRandomFactory = null], [], 'org.allbinary.business.advertisement', class).

jmethod('JcAdvertisements', s, jclinit, [],
    [nop]).

jmethod('JcAdvertisements', s, jnew, [],
    [ret(alloc('JcAdvertisements', jinit_JcAdvertisements, [], false))]).

jmethod('JcAdvertisements', i, jinit_JcAdvertisements, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_bannerList), new('JcBasicArrayListD', [])),
        set(fld(this, f_pageList), new('JcBasicArrayListD', [])),
        set(fld(this, f_myRandomFactory), scall('JcMyRandomFactory', jm_getInstance, []))]).

    
jmethod('JcAdvertisements', i, jm_addPage, [l_advertisementProcessorInterface],
    [nop,
        if(not(send(fld(this, f_pageList), jm_contains, [l_advertisementProcessorInterface])), [
            do(send(fld(this, f_pageList), jm_add, [l_advertisementProcessorInterface]))], [])]).

    
jmethod('JcAdvertisements', i, jm_startRandomPage, [],
    [nop,
        local(l_size, send(fld(this, f_pageList), jm_size, [])),
        if(cmp(gt, l_size, 0), [
            local(l_random, send(fld(this, f_myRandomFactory), jm_getAbsoluteNextInt, [l_size])),
            local(l_advertisementProcessorInterface, idx(fld(fld(this, f_pageList), f_objectArray), l_random)),
            do(send(l_advertisementProcessorInterface, jm_start, []))], [])]).

    
jmethod('JcAdvertisements', i, jm_processRandomPage, [],
    [nop,
        if(send(scall('JcLockedUtil', jm_getInstance, []), jm_isLocked, []), [
            local(l_size, send(fld(this, f_pageList), jm_size, [])),
            if(cmp(gt, l_size, 0), [
                local(l_random, send(fld(this, f_myRandomFactory), jm_getAbsoluteNextInt, [l_size])),
                local(l_advertisementProcessorInterface, idx(fld(fld(this, f_pageList), f_objectArray), l_random)),
                do(send(l_advertisementProcessorInterface, jm_process, []))], [])], [])]).

    
jmethod('JcAdvertisements', i, jm_stopAllPage, [],
    [nop,
        for([local(l_index, send(fld(this, f_pageList), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            local(l_advertisementProcessorInterface, idx(fld(fld(this, f_pageList), f_objectArray), l_index)),
            do(send(l_advertisementProcessorInterface, jm_stop, []))])]).

    
jmethod('JcAdvertisements', i, jm_addBanner, [l_advertisementProcessorInterface],
    [nop,
        if(not(send(fld(this, f_bannerList), jm_contains, [l_advertisementProcessorInterface])), [
            do(send(fld(this, f_bannerList), jm_add, [l_advertisementProcessorInterface]))], [])]).

    
jmethod('JcAdvertisements', i, jm_startAll, [],
    [nop,
        for([local(l_index, send(fld(this, f_bannerList), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            local(l_advertisementProcessorInterface, idx(fld(fld(this, f_bannerList), f_objectArray), l_index)),
            do(send(l_advertisementProcessorInterface, jm_start, []))])]).

    
jmethod('JcAdvertisements', i, jm_stopAllBanner, [],
    [nop,
        for([local(l_index, send(fld(this, f_bannerList), jm_size, []))], cmp(ge, pre(l_index, i, -1), 0), [], [
            local(l_advertisementProcessorInterface, idx(fld(fld(this, f_bannerList), f_objectArray), l_index)),
            do(send(l_advertisementProcessorInterface, jm_stop, []))])]).

    
jmethod('JcAdvertisements', i, jm_getBanner, [l_index],
    [nop,
        local(l_advertisementProcessorInterface, idx(fld(fld(this, f_bannerList), f_objectArray), l_index)),
        ret(l_advertisementProcessorInterface)]).

    
jmethod('JcAdvertisements', i, jm_stopAll, [],
    [nop,
        do(send(this, jm_stopAllBanner, [])),
        do(send(this, jm_stopAllPage, []))]).

