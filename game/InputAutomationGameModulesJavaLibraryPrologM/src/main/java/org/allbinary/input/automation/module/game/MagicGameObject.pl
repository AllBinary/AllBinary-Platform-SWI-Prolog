% Generated Code Do Not Modify

jclass('JcMagicGameObject', 'JcMeteredGameObject', ['JcMagicGameObjectInterface'], [f_MP_LABEL = null], [], 'org.allbinary.input.automation.module.game', class).

jmethod('JcMagicGameObject', s, jclinit, [],
    [nop,
        do(scall('JcMeteredGameObject', jclinit, []))]).

    
jmethod('JcMagicGameObject', s, jnew, [l_bufferedImage, l_minX, l_maxX, l_y],
    [ret(alloc('JcMagicGameObject', jinit_JcMagicGameObject, [l_bufferedImage, l_minX, l_maxX, l_y], false))]).

jmethod('JcMagicGameObject', i, jinit_JcMagicGameObject, [l_bufferedImage, l_minX, l_maxX, l_y],
    [nop,
        do(nv(this, 'JcMeteredGameObject', jinit_JcMeteredGameObject, [l_bufferedImage, l_minX, l_maxX, l_y])),
        set(fld(this, f_MP_LABEL), "MP:")]).

    
jmethod('JcMagicGameObject', i, jm_toString, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcCommonSeps', jm_getInstance, []), f_NEW_LINE)])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_MP_LABEL)])),
        do(send(l_stringBuffer, jm_append, [sup(this, 'JcMeteredGameObject', jm_toString, [])])),
        ret(send(l_stringBuffer, jm_toString, []))]).

