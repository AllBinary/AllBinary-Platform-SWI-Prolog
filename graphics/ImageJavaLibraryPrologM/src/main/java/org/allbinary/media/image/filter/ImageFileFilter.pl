% Generated Code Do Not Modify

jclass('JcImageFileFilter', 'JcFileFilter', [], [], [], 'org.allbinary.media.image.filter', class).

jmethod('JcImageFileFilter', s, jclinit, [],
    [nop,
        do(scall('JcFileFilter', jclinit, []))]).

jmethod('JcImageFileFilter', s, jnew, [],
    [ret(alloc('JcImageFileFilter', jinit_JcImageFileFilter, [], false))]).

jmethod('JcImageFileFilter', i, jinit_JcImageFileFilter, [],
    [do(nv(this, 'JcFileFilter', jinit_JcFileFilter, []))]).

    
jmethod('JcImageFileFilter', i, jm_accept, [l_f],
    [nop,
        if(send(l_f, jm_isDirectory, []), [
            ret(true)], []),
        local(l_s, send(l_f, jm_getName, [])),
        local(l_i, sendh(l_s, jm_lastIndexOf, [46], ['C'])),
        if(and(cmp(gt, l_i, 0), cmp(lt, l_i, bin(i, sub, send(l_s, jm_length, []), 1))), [
            local(l_ext, send(send(l_s, jm_substring, [bin(i, add, l_i, 1)]), jm_toLowerCase, [])),
            if(or(send(l_ext, jm_equals, ["jpg"]), send(l_ext, jm_equals, ["jpeg"])), [
                ret(true)], [])], []),
        ret(false)]).

    
jmethod('JcImageFileFilter', i, jm_getDescription, [],
    [nop,
        ret("Accepts .jpg and .jpeg files")]).

