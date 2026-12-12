% Generated Code Do Not Modify

jclass('JcDisposalUtil', 'JObject', [], [f_commonStrings = null], ['instance' = null], 'org.allbinary', class).

jmethod('JcDisposalUtil', s, jclinit, [],
    [nop,
        set(sf('JcDisposalUtil', 'instance'), new('JcDisposalUtil', []))]).

jmethod('JcDisposalUtil', s, jnew, [],
    [ret(alloc('JcDisposalUtil', jinit_JcDisposalUtil, [], false))]).

jmethod('JcDisposalUtil', i, jinit_JcDisposalUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, []))]).

    
jmethod('JcDisposalUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDisposalUtil', 'instance'))]).

    
jmethod('JcDisposalUtil', i, jm_disposeImage, [l_image],
    [nop,
        if(eq(l_image, null), [
            ret], []),
        if(send(l_image, jm_isMutable, []), [
            local(l_mutableImage, l_image),
            do(send(this, jm_disposeResource, [send(l_mutableImage, jm_getImage, [])]))], [])]).

    
jmethod('JcDisposalUtil', i, jm_disposeResource, [l_resource],
    [nop,
        if(not(send(l_resource, jm_isDisposed, [])), [
            do(rt(println, [str(fld(fld(this, f_commonStrings), f_CLOSE))])),
            do(send(l_resource, jm_dispose, []))], [])]).

