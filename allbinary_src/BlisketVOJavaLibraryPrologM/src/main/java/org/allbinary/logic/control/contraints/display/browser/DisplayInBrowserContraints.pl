% Generated Code Do Not Modify

jclass('JcDisplayInBrowserContraints', 'JObject', ['JcDisplayInBrowserContraintsInterface'], [f_frameable = false, f_mountable = false, f_quickFrameable = false, f_mountedLink = null], [], 'org.allbinary.logic.control.contraints.display.browser', class).

jmethod('JcDisplayInBrowserContraints', s, jclinit, [],
    [nop]).

    
jmethod('JcDisplayInBrowserContraints', s, jnew, [l_node],
    [ret(alloc('JcDisplayInBrowserContraints', jinit_JcDisplayInBrowserContraints, [l_node], false))]).

jmethod('JcDisplayInBrowserContraints', i, jinit_JcDisplayInBrowserContraints, [l_node],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcDisplayInBrowserContraints', i, jm_isMountable, [],
    [nop,
        ret(fld(this, f_mountable))]).

    
jmethod('JcDisplayInBrowserContraints', i, jm_setMountable, [l_mountable],
    [nop,
        set(fld(this, f_mountable), l_mountable)]).

    
jmethod('JcDisplayInBrowserContraints', i, jm_isFrameable, [],
    [nop,
        ret(fld(this, f_frameable))]).

    
jmethod('JcDisplayInBrowserContraints', i, jm_setFrameable, [l_frameable],
    [nop,
        set(fld(this, f_frameable), l_frameable)]).

    
jmethod('JcDisplayInBrowserContraints', i, jm_isQuickFrameable, [],
    [nop,
        ret(fld(this, f_quickFrameable))]).

    
jmethod('JcDisplayInBrowserContraints', i, jm_setQuickFrameable, [l_quickFrameable],
    [nop,
        set(fld(this, f_quickFrameable), l_quickFrameable)]).

    
jmethod('JcDisplayInBrowserContraints', i, jm_getMountedLink, [],
    [nop,
        ret(fld(this, f_mountedLink))]).

    
jmethod('JcDisplayInBrowserContraints', i, jm_setMountedLink, [l_mountedLink],
    [nop,
        set(fld(this, f_mountedLink), l_mountedLink)]).

