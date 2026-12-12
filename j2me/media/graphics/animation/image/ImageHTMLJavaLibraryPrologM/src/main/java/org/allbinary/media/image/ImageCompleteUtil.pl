% Generated Code Do Not Modify

jclass('JcImageCompleteUtil', 'JObject', [], [f_timeDelayHelper = null, f_allTimeDelayHelper = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageCompleteUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageCompleteUtil', 'instance'), new('JcImageCompleteUtil', []))]).

jmethod('JcImageCompleteUtil', s, jnew, [],
    [ret(alloc('JcImageCompleteUtil', jinit_JcImageCompleteUtil, [], false))]).

jmethod('JcImageCompleteUtil', i, jinit_JcImageCompleteUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_timeDelayHelper), new('JcTimeDelayHelper', [18000])),
        set(fld(this, f_allTimeDelayHelper), new('JcTimeDelayHelper', [120000]))]).

    
jmethod('JcImageCompleteUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageCompleteUtil', 'instance'))]).

    
jmethod('JcImageCompleteUtil', i, jm_waitForImage, [l_image, l_name],
    [nop,
        do(send(fld(this, f_timeDelayHelper), jm_setStartTime, [])),
        do(send(this, jm_waitForATime, [l_image, l_name, fld(this, f_timeDelayHelper)]))]).

    
jmethod('JcImageCompleteUtil', i, jm_isReady, [l_image, l_name, l_timeDelayHelper],
    [nop,
        local(l_playnImage, l_image),
        if(and(not(send(send(l_playnImage, jm_getImage, []), jm_isReady, [])), eq(bin(i, add, send(send(l_playnImage, jm_getImage, []), jm_width, []), send(send(l_playnImage, jm_getImage, []), jm_height, [])), 0)), [
            if(send(l_timeDelayHelper, jm_isTime, []), [
                throw(new('JcException', [cat(str("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: "), str(l_name))]))], []),
            ret(false)], []),
        ret(true)]).

    
jmethod('JcImageCompleteUtil', i, jm_waitForATime, [l_image, l_name, l_timeDelayHelper],
    [nop,
        local(l_playnImage, l_image),
        while(and(not(send(send(l_playnImage, jm_getImage, []), jm_isReady, [])), eq(bin(i, add, send(send(l_playnImage, jm_getImage, []), jm_width, []), send(send(l_playnImage, jm_getImage, []), jm_height, [])), 0)), [
            if(send(l_timeDelayHelper, jm_isTime, []), [
                throw(new('JcException', [cat(str("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: "), str(l_name))]))], [])])]).

    
jmethod('JcImageCompleteUtil', i, jm_waitForAll, [],
    [nop,
        do(send(fld(this, f_allTimeDelayHelper), jm_setStartTime, [])),
        local(l_hashtable, send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_getHashtable, [])),
        local(l_objectArray, send(scall('JcHashtableUtil', jm_getInstance, []), jm_getKeysAsArray, [l_hashtable])),
        local(l_size, alen(l_objectArray)),
        do(scall('JcPreLogUtil', jm_put, [cat(str("Total: "), str(l_size)), this, "waitForAll"])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(this, jm_waitForATime, [send(l_hashtable, jm_get, [idx(l_objectArray, l_index)]), idx(l_objectArray, l_index), fld(this, f_allTimeDelayHelper)]))])]).

