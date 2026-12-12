% Generated Code Do Not Modify

jclass('JcInitializerData', 'JObject', [], [f_DBUSER = null, f_DBPASSWORD = null, f_ADMINJDBCDRIVER = null, f_ADMINSCHEMA = null, f_ADMINSERVER = null, f_ADMINPORT = null, f_CUSTOMERJDBCDRIVER = null, f_CUSTOMERNAME = null, f_CUSTOMERUSERNAME = null, f_CUSTOMERPASSWORD = null, f_CUSTOMERSCHEMA = null, f_CUSTOMERSERVER = null, f_CUSTOMERPORT = null, f_HISTORYJDBCDRIVER = null, f_HISTORYNAME = null, f_HISTORYUSERNAME = null, f_HISTORYPASSWORD = null, f_HISTORYSCHEMA = null, f_HISTORYSERVER = null, f_HISTORYPORT = null, f_LOGJDBCDRIVER = null, f_LOGNAME = null, f_LOGUSERNAME = null, f_LOGPASSWORD = null, f_LOGSCHEMA = null, f_LOGSERVER = null, f_LOGPORT = null, f_INVENTORYJDBCDRIVER = null, f_INVENTORYNAME = null, f_INVENTORYUSERNAME = null, f_INVENTORYPASSWORD = null, f_INVENTORYSCHEMA = null, f_INVENTORYSERVER = null, f_INVENTORYPORT = null, f_STATICPAGESJDBCDRIVER = null, f_STATICPAGESNAME = null, f_STATICPAGESUSERNAME = null, f_STATICPAGESPASSWORD = null, f_STATICPAGESSCHEMA = null, f_STATICPAGESSERVER = null, f_STATICPAGESPORT = null], ['instance' = null], 'org.allbinary.business.installer', class).

jmethod('JcInitializerData', s, jclinit, [],
    [nop,
        set(sf('JcInitializerData', 'instance'), new('JcInitializerData', []))]).

jmethod('JcInitializerData', s, jnew, [],
    [ret(alloc('JcInitializerData', jinit_JcInitializerData, [], false))]).

jmethod('JcInitializerData', i, jinit_JcInitializerData, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_DBUSER), "DBUSER"),
        set(fld(this, f_DBPASSWORD), "DBPASSWORD"),
        set(fld(this, f_ADMINJDBCDRIVER), "ADMIN_JDBCDRIVER"),
        set(fld(this, f_ADMINSCHEMA), "ADMINSCHEMA"),
        set(fld(this, f_ADMINSERVER), "ADMINSERVER"),
        set(fld(this, f_ADMINPORT), "ADMINPORT"),
        set(fld(this, f_CUSTOMERJDBCDRIVER), "CUSTOMER_JDBCDRIVER"),
        set(fld(this, f_CUSTOMERNAME), "CUSTOMERNAME"),
        set(fld(this, f_CUSTOMERUSERNAME), "CUSTOMERUSERNAME"),
        set(fld(this, f_CUSTOMERPASSWORD), "CUSTOMERPASSWORD"),
        set(fld(this, f_CUSTOMERSCHEMA), "CUSTOMERSCHEMA"),
        set(fld(this, f_CUSTOMERSERVER), "CUSTOMERSERVER"),
        set(fld(this, f_CUSTOMERPORT), "CUSTOMERPORT"),
        set(fld(this, f_HISTORYJDBCDRIVER), "HISTORY_JDBCDRIVER"),
        set(fld(this, f_HISTORYNAME), "HISTORYNAME"),
        set(fld(this, f_HISTORYUSERNAME), "HISTORYUSERNAME"),
        set(fld(this, f_HISTORYPASSWORD), "HISTORYPASSWORD"),
        set(fld(this, f_HISTORYSCHEMA), "HISTORYSCHEMA"),
        set(fld(this, f_HISTORYSERVER), "HISTORYSERVER"),
        set(fld(this, f_HISTORYPORT), "HISTORYPORT"),
        set(fld(this, f_LOGJDBCDRIVER), "LOG_JDBCDRIVER"),
        set(fld(this, f_LOGNAME), "LOGNAME"),
        set(fld(this, f_LOGUSERNAME), "LOGUSERNAME"),
        set(fld(this, f_LOGPASSWORD), "LOGPASSWORD"),
        set(fld(this, f_LOGSCHEMA), "LOGSCHEMA"),
        set(fld(this, f_LOGSERVER), "LOGSERVER"),
        set(fld(this, f_LOGPORT), "LOGPORT"),
        set(fld(this, f_INVENTORYJDBCDRIVER), "INVENTORY_JDBCDRIVER"),
        set(fld(this, f_INVENTORYNAME), "INVENTORYNAME"),
        set(fld(this, f_INVENTORYUSERNAME), "INVENTORYUSERNAME"),
        set(fld(this, f_INVENTORYPASSWORD), "INVENTORYPASSWORD"),
        set(fld(this, f_INVENTORYSCHEMA), "INVENTORYSCHEMA"),
        set(fld(this, f_INVENTORYSERVER), "INVENTORYSERVER"),
        set(fld(this, f_INVENTORYPORT), "INVENTORYPORT"),
        set(fld(this, f_STATICPAGESJDBCDRIVER), "STATICPAGES_JDBCDRIVER"),
        set(fld(this, f_STATICPAGESNAME), "STATICPAGESNAME"),
        set(fld(this, f_STATICPAGESUSERNAME), "STATICPAGESUSERNAME"),
        set(fld(this, f_STATICPAGESPASSWORD), "STATICPAGESPASSWORD"),
        set(fld(this, f_STATICPAGESSCHEMA), "STATICPAGESSCHEMA"),
        set(fld(this, f_STATICPAGESSERVER), "STATICPAGESSERVER"),
        set(fld(this, f_STATICPAGESPORT), "STATICPAGESPORT")]).

    
jmethod('JcInitializerData', s, jm_getInstance, [],
    [nop,
        ret(sf('JcInitializerData', 'instance'))]).

    
jmethod('JcInitializerData', i, jm_getJdbcDriverSolutionInfo, [],
    [nop,
        local(l_stringBuffer, new('JcStringMaker', [])),
        do(send(l_stringBuffer, jm_append, ["The following describes the possible problems and solutions regarding the Jdbc Driver error(s):<p/>"])),
        do(send(l_stringBuffer, jm_append, ["1. A JDBC driver you specified is not in your classpath.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution 1: Move the JDBC driver into any directory specified in the existing classpath. <br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution 2: Add the directory that contains the JDBC driver to the classpath.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution 3: Add the JDBC driver to the WEB-INF/lib directory where you installed this webapp.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["2. The JDBC driver you specified does not exit.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution: Get a JDBC driver. <br/>"])),
        do(send(l_stringBuffer, jm_append, ["3. The JDBC driver you specified is not valid.<br/>"])),
        do(send(l_stringBuffer, jm_append, ["Solution: Use a valid JDBC driver.<p/>"])),
        ret(send(l_stringBuffer, jm_toString, []))]).

