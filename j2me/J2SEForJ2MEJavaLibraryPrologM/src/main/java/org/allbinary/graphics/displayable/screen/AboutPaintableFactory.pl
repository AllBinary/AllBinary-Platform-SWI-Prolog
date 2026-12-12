% Generated Code Do Not Modify

jclass('JcAboutPaintableFactory', 'JObject', [], [f_paintableArray = null], ['instance' = null], 'org.allbinary.graphics.displayable.screen', class).

jmethod('JcAboutPaintableFactory', s, jclinit, [],
    [nop,
        set(sf('JcAboutPaintableFactory', 'instance'), new('JcAboutPaintableFactory', []))]).

    
jmethod('JcAboutPaintableFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAboutPaintableFactory', 'instance'))]).

    
jmethod('JcAboutPaintableFactory', s, jnew, [],
    [ret(alloc('JcAboutPaintableFactory', jinit_JcAboutPaintableFactory, [], false))]).

jmethod('JcAboutPaintableFactory', i, jinit_JcAboutPaintableFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_paintableArray), arr([scall('JcNullPaintable', jm_getInstance, [])])),
        local(l_INFO, arr(["Built with the", "AllBinary Platform", fld(scall('JcStringUtil', jm_getInstance, []), f_EMPTY_STRING), "Comments or Questions:", "support@allbinary.com"])),
        local(l_DEVELOPERS, arr(["Developed By:", "Travis Berthelot"])),
        set(fld(this, f_paintableArray), send(scall('JcAboutPaintable', jm_getInstance, [l_INFO, l_DEVELOPERS]), jm_getPaintableArrayInstance, []))]).

