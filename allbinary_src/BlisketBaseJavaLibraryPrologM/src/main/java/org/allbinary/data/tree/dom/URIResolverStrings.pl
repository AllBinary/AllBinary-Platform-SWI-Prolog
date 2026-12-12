% Generated Code Do Not Modify

jclass('JcURIResolverStrings', 'JObject', [], [f_IMPORT_URL = null, f_ATTEMPT = null, f_BASE = null, f_NEW_PATH = null, f_NOTE = null, f_URL_GLOBAL = null, f_REQUIRED_EXTENSION = null, f_RESOLVE = null], ['instance' = null], 'org.allbinary.data.tree.dom', class).

jmethod('JcURIResolverStrings', s, jclinit, [],
    [nop,
        set(sf('JcURIResolverStrings', 'instance'), new('JcURIResolverStrings', []))]).

jmethod('JcURIResolverStrings', s, jnew, [],
    [ret(alloc('JcURIResolverStrings', jinit_JcURIResolverStrings, [], false))]).

jmethod('JcURIResolverStrings', i, jinit_JcURIResolverStrings, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_IMPORT_URL), "/{import url}"),
        set(fld(this, f_ATTEMPT), "attempt to use xsl:import: href="),
        set(fld(this, f_BASE), jesc("\\nBase= ")),
        set(fld(this, f_NEW_PATH), jesc("\\nNew path= ")),
        set(fld(this, f_NOTE), jesc("\\nNote: ")),
        set(fld(this, f_URL_GLOBAL), " is a urlglobal"),
        set(fld(this, f_REQUIRED_EXTENSION), jesc("\\nRequired Extension: ")),
        set(fld(this, f_RESOLVE), "resolve")]).

    
jmethod('JcURIResolverStrings', s, jm_getInstance, [],
    [nop,
        ret(sf('JcURIResolverStrings', 'instance'))]).

