% Generated Code Do Not Modify

jclass('JcImageIconUnique', 'JcImageIcon', [], [f_id = 0], [], 'org.allbinary.image.gui', class).

jmethod('JcImageIconUnique', s, jclinit, [],
    [nop,
        do(scall('JcImageIcon', jclinit, []))]).

    
jmethod('JcImageIconUnique', s, jnew, [l_bufferedImage, l_index],
    [ret(alloc('JcImageIconUnique', jinit_JcImageIconUnique, [l_bufferedImage, l_index], false))]).

jmethod('JcImageIconUnique', i, jinit_JcImageIconUnique, [l_bufferedImage, l_index],
    [nop,
        do(nv(this, 'JcImageIcon', jinit_JcImageIcon, [l_bufferedImage])),
        do(send(this, jm_setId, [l_index]))]).

    
jmethod('JcImageIconUnique', i, jm_getId, [],
    [nop,
        ret(fld(this, f_id))]).

    
jmethod('JcImageIconUnique', i, jm_setId, [l_id],
    [nop,
        set(fld(this, f_id), l_id)]).

