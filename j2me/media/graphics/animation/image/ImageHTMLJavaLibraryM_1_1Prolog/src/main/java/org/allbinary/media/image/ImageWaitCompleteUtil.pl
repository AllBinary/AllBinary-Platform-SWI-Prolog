% Generated Code Do Not Modify

jclass('JcImageWaitCompleteUtil', 'JcImageCompleteUtil', [], [f_logUtil = null, f_timeDelayHelper_ImageWaitCompleteUtil = null, f_allTimeDelayHelper_ImageWaitCompleteUtil = null], [], 'org.allbinary.media.image', class).

jmethod('JcImageWaitCompleteUtil', s, jclinit, [],
    [nop,
        do(scall('JcImageCompleteUtil', jclinit, []))]).

    
jmethod('JcImageWaitCompleteUtil', s, jnew, [],
    [ret(alloc('JcImageWaitCompleteUtil', jinit_JcImageWaitCompleteUtil, [], false))]).

jmethod('JcImageWaitCompleteUtil', i, jinit_JcImageWaitCompleteUtil, [],
    [nop,
        do(nv(this, 'JcImageCompleteUtil', jinit_JcImageCompleteUtil, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_timeDelayHelper_ImageWaitCompleteUtil), new('JcTimeDelayHelper', [18000])),
        set(fld(this, f_allTimeDelayHelper_ImageWaitCompleteUtil), new('JcTimeDelayHelper', [120000]))]).

    
jmethod('JcImageWaitCompleteUtil', i, jm_waitForImage, [l_image, l_name],
    [nop,
        if(any([and(ne(l_image, null), not(inst(l_image, 'JcImage')))]), [ret(sup(this, 'JcImageCompleteUtil', jm_waitForImage, [l_image, l_name]))], []),
        do(send(fld(this, f_timeDelayHelper_ImageWaitCompleteUtil), jm_setStartTimeTNT, [])),
        do(send(this, jm_waitForATime, [l_image, l_name, fld(this, f_timeDelayHelper_ImageWaitCompleteUtil)]))]).

    
jmethod('JcImageWaitCompleteUtil', i, jm_handleTimeout, [l_name],
    [nop,
        if(send(fld(this, f_timeDelayHelper_ImageWaitCompleteUtil), jm_isTimeTNT, []), [
            throw(new('JcException', [cat(str("isReady: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: "), str(l_name))]))], [])]).

    
jmethod('JcImageWaitCompleteUtil', i, jm_waitForATime, [l_image, l_name, l_timeDelayHelper],
    [nop,
        if(any([and(ne(l_image, null), not(inst(l_image, 'JcImage'))), and(ne(l_timeDelayHelper, null), not(inst(l_timeDelayHelper, 'JcTimeDelayHelper')))]), [ret(sup(this, 'JcImageCompleteUtil', jm_waitForATime, [l_image, l_name, l_timeDelayHelper]))], []),
        local(l_playnImage, l_image),
        local(l_playnCoreImage, send(l_playnImage, jm_getImage, [])),
        while(or(not(send(l_playnCoreImage, jm_isReady, [])), cmp(le, bin(i, add, send(l_playnCoreImage, jm_width, []), send(l_playnCoreImage, jm_height, [])), 0)), [
            if(send(l_timeDelayHelper, jm_isTimeTNT, []), [
                throw(new('JcException', [cat(str("waitFor: Timeout Waiting or GameHtmlHasLoadedResourcesProcessor does not have this Image: "), str(l_name))]))], [])]),
        if(not(send(l_image, jm_isReady, [])), [
            do(send(l_image, jm_init, [send(l_image, jm_getImage, [])]))], [])]).

    
jmethod('JcImageWaitCompleteUtil', i, jm_waitForAll, [],
    [nop,
        do(send(fld(this, f_allTimeDelayHelper_ImageWaitCompleteUtil), jm_setStartTimeTNT, [])),
        local(l_hashtable, send(scall('JcGameFeatureImageCacheFactory', jm_getInstance, []), jm_getHashtableP, [])),
        local(l_objectArray, send(scall('JcHashtableUtil', jm_getInstance, []), jm_getKeysAsArray, [l_hashtable])),
        local(l_size, alen(l_objectArray)),
        do(scall('JcPreLogUtil', jm_put, [cat(str("Image Total: "), str(l_size)), this, "waitForAll"])),
        for([local(l_index, 0)], cmp(lt, l_index, l_size), [do(pre(l_index, i, 1))], [
            do(send(this, jm_waitForATime, [send(l_hashtable, jm_get, [idx(l_objectArray, l_index)]), idx(l_objectArray, l_index), fld(this, f_allTimeDelayHelper_ImageWaitCompleteUtil)]))])]).

