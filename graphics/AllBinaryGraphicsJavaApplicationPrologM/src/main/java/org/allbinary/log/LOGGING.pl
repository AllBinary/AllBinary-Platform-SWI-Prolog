% Generated Code Do Not Modify

jclass('JcLOGGING', 'JObject', [], [f_name = null], ['logging' = null, 'GRAPHICSPAINT' = null, 'GRAPHICSCREATION' = null, 'GRAPHICSDELETION' = null, 'LOADINGERROR' = null, 'MENUEVENT' = null, 'MOUSEEVENT' = null, 'KEYEVENT' = null, 'ACTIONEVENT' = null, 'ADJUSTMENTEVENT' = null, 'COMPONENTEVENT' = null, 'CONTAINEREVENT' = null, 'FOCUSEVENT' = null, 'HIERARCHYEVENT' = null, 'INPUTEVENT' = null, 'INVOCATIONEVENT' = null, 'ITEMEVENT' = null, 'PAINTEVENT' = null, 'TEXTEVENT' = null, 'WINDOWEVENT' = null], 'org.allbinary.log', class).

jmethod('JcLOGGING', s, jclinit, [],
    [nop,
        set(sf('JcLOGGING', 'logging'), new('JcBasicArrayListD', [])),
        set(sf('JcLOGGING', 'GRAPHICSPAINT'), new('JcLOGGING', ["Graphics Paint"])),
        set(sf('JcLOGGING', 'GRAPHICSCREATION'), new('JcLOGGING', ["Graphics Creation"])),
        set(sf('JcLOGGING', 'GRAPHICSDELETION'), new('JcLOGGING', ["Graphics Deletion"])),
        set(sf('JcLOGGING', 'LOADINGERROR'), new('JcLOGGING', ["Loading Error"])),
        set(sf('JcLOGGING', 'MENUEVENT'), new('JcLOGGING', ["Menu Action Event"])),
        set(sf('JcLOGGING', 'MOUSEEVENT'), new('JcLOGGING', ["Mouse Action Event"])),
        set(sf('JcLOGGING', 'KEYEVENT'), new('JcLOGGING', ["Keyboard Action Event"])),
        set(sf('JcLOGGING', 'ACTIONEVENT'), new('JcLOGGING', ["Action Event"])),
        set(sf('JcLOGGING', 'ADJUSTMENTEVENT'), new('JcLOGGING', ["Adjustment Action Event"])),
        set(sf('JcLOGGING', 'COMPONENTEVENT'), new('JcLOGGING', ["Component Action Event"])),
        set(sf('JcLOGGING', 'CONTAINEREVENT'), new('JcLOGGING', ["Container Action Event"])),
        set(sf('JcLOGGING', 'FOCUSEVENT'), new('JcLOGGING', ["Focus Action Event"])),
        set(sf('JcLOGGING', 'HIERARCHYEVENT'), new('JcLOGGING', ["Hierarchy Action Event"])),
        set(sf('JcLOGGING', 'INPUTEVENT'), new('JcLOGGING', ["Input Action Event"])),
        set(sf('JcLOGGING', 'INVOCATIONEVENT'), new('JcLOGGING', ["Invocation Action Event"])),
        set(sf('JcLOGGING', 'ITEMEVENT'), new('JcLOGGING', ["Item Action Event"])),
        set(sf('JcLOGGING', 'PAINTEVENT'), new('JcLOGGING', ["Paint Action Event"])),
        set(sf('JcLOGGING', 'TEXTEVENT'), new('JcLOGGING', ["Text Action Event"])),
        set(sf('JcLOGGING', 'WINDOWEVENT'), new('JcLOGGING', ["Window Action Event"]))]).

    
jmethod('JcLOGGING', s, jnew, [l_value],
    [ret(alloc('JcLOGGING', jinit_JcLOGGING, [l_value], false))]).

jmethod('JcLOGGING', i, jinit_JcLOGGING, [l_value],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_name), l_value),
        do(send(sf('JcLOGGING', 'logging'), jm_add, [l_value]))]).

    
jmethod('JcLOGGING', s, jm_contains, [l_logType],
    [nop,
        ret(send(sf('JcLOGGING', 'logging'), jm_contains, [send(l_logType, jm_toString, [])]))]).

    
jmethod('JcLOGGING', i, jm_toString, [],
    [nop,
        ret(fld(this, f_name))]).

