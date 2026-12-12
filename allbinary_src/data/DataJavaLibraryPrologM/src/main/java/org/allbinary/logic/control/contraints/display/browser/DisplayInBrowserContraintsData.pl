% Generated Code Do Not Modify

jclass('JcDisplayInBrowserContraintsData', 'JObject', [], [], ['NAME' = null, 'FRAMEABLE' = null, 'MOUNTABLE' = null, 'QUICKFRAMEABLE' = null, 'MOUNTABLELINK' = null], 'org.allbinary.logic.control.contraints.display.browser', class).

jmethod('JcDisplayInBrowserContraintsData', s, jclinit, [],
    [nop,
        set(sf('JcDisplayInBrowserContraintsData', 'NAME'), "DISPLAYBROWSERCONSTRAINTS_NAME"),
        set(sf('JcDisplayInBrowserContraintsData', 'FRAMEABLE'), "DISPLAYBROWSERCONSTRAINTS_FRAMEABLE"),
        set(sf('JcDisplayInBrowserContraintsData', 'MOUNTABLE'), "DISPLAYBROWSERCONSTRAINTS_MOUNTABLE"),
        set(sf('JcDisplayInBrowserContraintsData', 'QUICKFRAMEABLE'), "DISPLAYBROWSERCONSTRAINTS_QUICKFRAMEABLE"),
        set(sf('JcDisplayInBrowserContraintsData', 'MOUNTABLELINK'), "DISPLAYBROWSERCONSTRAINTS_MOUNTABLELINK")]).

    
jmethod('JcDisplayInBrowserContraintsData', s, jnew, [],
    [ret(alloc('JcDisplayInBrowserContraintsData', jinit_JcDisplayInBrowserContraintsData, [], false))]).

jmethod('JcDisplayInBrowserContraintsData', i, jinit_JcDisplayInBrowserContraintsData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, []))]).

