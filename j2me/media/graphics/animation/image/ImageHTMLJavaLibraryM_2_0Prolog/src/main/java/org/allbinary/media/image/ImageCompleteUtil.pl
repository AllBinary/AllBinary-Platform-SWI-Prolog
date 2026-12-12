% Generated Code Do Not Modify

jclass('JcImageCompleteUtil', 'JObject', [], [f_ISREADY = null, f_COMPLETE = null], ['instance' = null], 'org.allbinary.media.image', class).

jmethod('JcImageCompleteUtil', s, jclinit, [],
    [nop,
        set(sf('JcImageCompleteUtil', 'instance'), new('JcImageCompleteUtil', []))]).

jmethod('JcImageCompleteUtil', s, jnew, [],
    [ret(alloc('JcImageCompleteUtil', jinit_JcImageCompleteUtil, [], false))]).

jmethod('JcImageCompleteUtil', i, jinit_JcImageCompleteUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_ISREADY), "isReady"),
        set(fld(this, f_COMPLETE), "Image loading complete for: ")]).

    
jmethod('JcImageCompleteUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcImageCompleteUtil', 'instance'))]).

    
jmethod('JcImageCompleteUtil', i, jm_waitForImage, [l_image, l_name],
    [nop]).

    
jmethod('JcImageCompleteUtil', i, jm_isReady, [l_image, l_name, l_timeDelayHelper],
    [nop,
        local(l_playnImage, l_image),
        local(l_playnCoreImage, send(l_playnImage, jm_getImage, [])),
        if(or(not(send(l_playnCoreImage, jm_isReady, [])), cmp(le, bin(i, add, send(l_playnCoreImage, jm_width, []), send(l_playnCoreImage, jm_height, [])), 0)), [
            do(send(this, jm_handleTimeout, [l_name])),
            ret(false)], []),
        if(not(send(l_image, jm_isReady, [])), [
            do(send(l_image, jm_init, [send(l_image, jm_getImage, [])])),
            if(not(send(l_image, jm_isReady, [])), [
                do(scall('JcPreLogUtil', jm_put, [cat(str("Waiting for Not Ready Image: "), str(send(l_image, jm_getName, []))), this, fld(this, f_ISREADY)]))], [])], []),
        local(l_commonStrings, scall('JcCommonStrings', jm_getInstance, [])),
        do(scall('JcPreLogUtil', jm_put, [cat(str(fld(this, f_COMPLETE)), str(send(l_image, jm_getName, []))), this, fld(l_commonStrings, f_SUCCESS)])),
        ret(true)]).

    
jmethod('JcImageCompleteUtil', i, jm_handleTimeout, [l_name],
    [nop]).

    
jmethod('JcImageCompleteUtil', i, jm_waitForAll, [],
    [nop]).

