% Generated Code Do Not Modify

jclass('JcInputOutputTypeData', 'JObject', [], [f_NAME = null, f_FILE = null, f_RESPONSE = null, f_DB = null, f_JSP = null, f_JSP_FRAGMENT = null, f_PHP = null, f_ASP = null, f_PL = null, f_DEFAULT = null, f_DEFAULT_FRAGMENT = null], ['instance' = null], 'org.allbinary.logic.io', class).

jmethod('JcInputOutputTypeData', s, jclinit, [],
    [nop,
        set(sf('JcInputOutputTypeData', 'instance'), new('JcInputOutputTypeData', []))]).

    
jmethod('JcInputOutputTypeData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInputOutputTypeData', 'instance'))]).

    
jmethod('JcInputOutputTypeData', s, jnew, [],
    [ret(alloc('JcInputOutputTypeData', jinit_JcInputOutputTypeData, [], false))]).

jmethod('JcInputOutputTypeData', i, jinit_JcInputOutputTypeData, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_NAME), "INPUT_OUTPUT_TYPE_NAME"),
        set(fld(this, f_FILE), "INPUT_OUTPUT_TYPE_FILE"),
        set(fld(this, f_RESPONSE), "INPUT_OUTPUT_TYPE_RESPONSE"),
        set(fld(this, f_DB), "INPUT_OUTPUT_TYPE_DB"),
        set(fld(this, f_JSP), "jsp"),
        set(fld(this, f_JSP_FRAGMENT), "jspf"),
        set(fld(this, f_PHP), "php"),
        set(fld(this, f_ASP), "asp"),
        set(fld(this, f_PL), "pl"),
        set(fld(this, f_DEFAULT), fld(this, f_JSP)),
        set(fld(this, f_DEFAULT_FRAGMENT), fld(this, f_JSP_FRAGMENT))]).

