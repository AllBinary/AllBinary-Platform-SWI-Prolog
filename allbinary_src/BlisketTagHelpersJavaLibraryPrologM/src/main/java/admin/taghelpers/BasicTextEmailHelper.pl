% Generated Code Do Not Modify

jclass('JcBasicTextEmailHelper', 'JcTagHelper', [], [f_abeClientInformation = null, f_hashMap = null, f_pageContext = null], [], 'admin.taghelpers', class).

jmethod('JcBasicTextEmailHelper', s, jclinit, [],
    [nop,
        do(scall('JcTagHelper', jclinit, []))]).

    
jmethod('JcBasicTextEmailHelper', s, jnew, [l_hashMap, l_pageContext],
    [ret(alloc('JcBasicTextEmailHelper', jinit_JcBasicTextEmailHelper, [l_hashMap, l_pageContext], false))]).

jmethod('JcBasicTextEmailHelper', i, jinit_JcBasicTextEmailHelper, [l_hashMap, l_pageContext],
    [nop,
        do(nv(this, 'JcTagHelper', jinit_JcTagHelper, [])),
        set(fld(this, f_abeClientInformation), scall('JcServiceClientInformationInterfaceFactory', jm_getInstance, [])),
        set(fld(this, f_pageContext), l_pageContext),
        set(fld(this, f_hashMap), l_hashMap)]).

    
jmethod('JcBasicTextEmailHelper', i, jm_send, [],
    [nop,
        local(l_adminEmailSubject, send(fld(this, f_hashMap), jm_get, ["Subject"])),
        local(l_adminEmailTextBody, send(fld(this, f_hashMap), jm_get, ["Body"])),
        local(l_adminBasicEmailInfo, new('JcAdminEmailInfo', [l_adminEmailSubject, l_adminEmailTextBody])),
        local(l_adminEmailInfo, new('JcEmailInfo', [l_adminBasicEmailInfo])),
        local(l_adminUserEmailEventHandler, send(scall('JcAdminUserEmailEventHandlerSingletons', jm_getInstance, []), jm_getInstance, [fld(this, f_abeClientInformation), sf('JcUserEmailEventNameData', 'INSTALLER')])),
        do(send(l_adminUserEmailEventHandler, jm_receiveEmailInfo, [sf('JcUserEmailEventNameData', 'INSTALLER'), l_adminEmailInfo]))]).

