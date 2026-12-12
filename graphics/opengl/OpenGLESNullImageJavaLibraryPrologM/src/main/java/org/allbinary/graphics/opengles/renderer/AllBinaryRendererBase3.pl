% Generated Code Do Not Modify

jclass('JcAllBinaryRendererBase3', 'JObject', [], [f_list = null], [], 'org.allbinary.graphics.opengles.renderer', class).

jmethod('JcAllBinaryRendererBase3', s, jclinit, [],
    [nop]).

jmethod('JcAllBinaryRendererBase3', s, jnew, [],
    [ret(alloc('JcAllBinaryRendererBase3', jinit_JcAllBinaryRendererBase3, [], false))]).

jmethod('JcAllBinaryRendererBase3', i, jinit_JcAllBinaryRendererBase3, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcAllBinaryRendererBase3', i, jm_update, [l_gl],
    [nop,
        while(cmp(gt, send(fld(this, f_list), jm_size, []), 0), [
            local(l_openGLESImage, send(fld(this, f_list), jm_removeAt, [0])),
            if(ne(l_openGLESImage, null), [
                do(send(l_openGLESImage, jm_set, [l_gl]))], [])])]).

    
jmethod('JcAllBinaryRendererBase3', i, jm_add, [l_image],
    [nop,
        do(send(fld(this, f_list), jm_add, [l_image]))]).

