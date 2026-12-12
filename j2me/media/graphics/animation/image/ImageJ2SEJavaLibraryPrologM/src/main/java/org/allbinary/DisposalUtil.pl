% Generated Code Do Not Modify

jclass('JcDisposalUtil', 'JObject', [], [], ['instance' = null], 'org.allbinary', class).

jmethod('JcDisposalUtil', s, jclinit, [],
    [nop,
        set(sf('JcDisposalUtil', 'instance'), new('JcDisposalUtil', []))]).

jmethod('JcDisposalUtil', s, jnew, [],
    [ret(alloc('JcDisposalUtil', jinit_JcDisposalUtil, [], false))]).

jmethod('JcDisposalUtil', i, jinit_JcDisposalUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDisposalUtil', s, jm_getInstance, [],
    [nop,
        ret(sf('JcDisposalUtil', 'instance'))]).

    
jmethod('JcDisposalUtil', i, jm_disposeImage, [l_image],
    [nop]).

    
jmethod('JcDisposalUtil', i, jm_disposeResource, [l_resource],
    [nop,
        if(not(send(l_resource, jm_isDisposed, [])), [
            do(send(l_resource, jm_dispose, []))], [])]).

