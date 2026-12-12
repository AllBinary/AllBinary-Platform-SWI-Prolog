% Generated Code Do Not Modify

jclass('JcAnimationFactoryInitializationVisitor', 'JObject', [], [f_width = 0, f_height = 0, f_dx = 0, f_dy = 0, f_originalDx = 0, f_originalDy = 0], [], 'org.allbinary.animation.image', class).

jmethod('JcAnimationFactoryInitializationVisitor', s, jclinit, [],
    [nop]).

jmethod('JcAnimationFactoryInitializationVisitor', s, jnew, [],
    [ret(alloc('JcAnimationFactoryInitializationVisitor', jinit_JcAnimationFactoryInitializationVisitor, [], false))]).

jmethod('JcAnimationFactoryInitializationVisitor', i, jinit_JcAnimationFactoryInitializationVisitor, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcAnimationFactoryInitializationVisitor', i, jm_visit, [],
    [nop]).

    
jmethod('JcAnimationFactoryInitializationVisitor', i, jm_toString, [],
    [nop,
        local(l_commonSeps, scall('JcCommonSeps', jm_getInstance, [])),
        local(l_commonLabels, scall('JcCommonLabels', jm_getInstance, [])),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(send(l_stringBuffer, jm_append, [fld(scall('JcPositionStrings', jm_getInstance, []), f_DX_LABEL)]), jm_appendfloat, [conv(d, fld(this, f_dx))])),
        do(send(send(l_stringBuffer, jm_append, [fld(scall('JcPositionStrings', jm_getInstance, []), f_DY_LABEL)]), jm_appendfloat, [conv(d, fld(this, f_dy))])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_WIDTH_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_width)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonSeps, f_SPACE)])),
        do(send(l_stringBuffer, jm_append, [fld(l_commonLabels, f_HEIGHT_LABEL)])),
        do(send(l_stringBuffer, jm_appendint, [fld(this, f_height)])),
        ret(send(l_stringBuffer, jm_toString, []))]).

