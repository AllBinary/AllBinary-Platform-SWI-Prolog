% Generated Code Do Not Modify

jclass('JcFREEBLISKET_PATH_GLOBALS', 'JObject', [], [f_INSTALLPATH = null, f_XSLPATH = null, f_TEMPLATEPATH = null, f_STYLEPATH = null, f_THEMEPATH = null, f_DBINITPATH = null, f_LINEDATAPATH = null, f_CONFIGURATIONPATH = null, f_USERCONFIGURATIONPATH = null, f_CONTEXTCONFIGURATIONPATH = null, f_LICENSEERRORPAGE = null, f_ERRORPAGE = null], ['instance' = null], 'org.allbinary.globals', class).

jmethod('JcFREEBLISKET_PATH_GLOBALS', s, jclinit, [],
    [nop,
        set(sf('JcFREEBLISKET_PATH_GLOBALS', 'instance'), new('JcFREEBLISKET_PATH_GLOBALS', []))]).

    
jmethod('JcFREEBLISKET_PATH_GLOBALS', s, jm_getInstance, [],
    [nop,
        ret(sf('JcFREEBLISKET_PATH_GLOBALS', 'instance'))]).

    
jmethod('JcFREEBLISKET_PATH_GLOBALS', s, jnew, [],
    [ret(alloc('JcFREEBLISKET_PATH_GLOBALS', jinit_JcFREEBLISKET_PATH_GLOBALS, [], false))]).

jmethod('JcFREEBLISKET_PATH_GLOBALS', i, jinit_JcFREEBLISKET_PATH_GLOBALS, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_TEMPLATEPATH), cat(str("template"), str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)))),
        set(fld(this, f_STYLEPATH), cat(str(cat(str(fld(this, f_TEMPLATEPATH)), str("style"))), str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)))),
        set(fld(this, f_THEMEPATH), cat(str(cat(str(fld(this, f_STYLEPATH)), str("theme"))), str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)))),
        set(fld(this, f_DBINITPATH), cat(str(cat(str(fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)), str("db"))), str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)))),
        set(fld(this, f_LINEDATAPATH), cat(str(cat(str(fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)), str("lineData"))), str(fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)))),
        set(fld(this, f_LICENSEERRORPAGE), "LicensingError.jsp"),
        set(fld(this, f_ERRORPAGE), "Error.jsp"),
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["install"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        set(fld(this, f_INSTALLPATH), send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcPATH_GLOBALS', jm_getInstance, []), f_INIT_PATH)])),
        do(send(l_stringBuffer, jm_append, ["views"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        set(fld(this, f_XSLPATH), send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_XSLPATH)])),
        do(send(l_stringBuffer, jm_append, ["configuration"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        set(fld(this, f_CONFIGURATIONPATH), send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_CONFIGURATIONPATH)])),
        do(send(l_stringBuffer, jm_append, ["user"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        set(fld(this, f_USERCONFIGURATIONPATH), send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])])),
        do(send(l_stringBuffer, jm_append, [fld(this, f_CONFIGURATIONPATH)])),
        do(send(l_stringBuffer, jm_append, ["context"])),
        do(send(l_stringBuffer, jm_append, [fld(scall('JcAbPathData', jm_getInstance, []), f_SEPARATOR)])),
        set(fld(this, f_CONTEXTCONFIGURATIONPATH), send(l_stringBuffer, jm_toString, [])),
        do(send(l_stringBuffer, jm_delete, [0, send(l_stringBuffer, jm_length, [])]))]).

