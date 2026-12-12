% Generated Code Do Not Modify

jclass('JcCommonLabels', 'JObject', [], [f_WIDTH_LABEL = null, f_HEIGHT_LABEL = null, f_END_LABEL = null, f_TOTAL_LABEL = null, f_INDEX_LABEL = null, f_START_LABEL = null, f_COMMAND_LABEL = null, f_NAME_LABEL = null, f_START = null, f_ELAPSED = null, f_CURRENT = null, f_NEXT = null, f_ITEM_LABEL = null, f_RESULT_ = null, f_COLON_SEP = null], ['instance' = null], 'org.allbinary.string', class).

jmethod('JcCommonLabels', s, jclinit, [],
    [nop,
        set(sf('JcCommonLabels', 'instance'), new('JcCommonLabels', []))]).

jmethod('JcCommonLabels', s, jnew, [],
    [ret(alloc('JcCommonLabels', jinit_JcCommonLabels, [], false))]).

jmethod('JcCommonLabels', i, jinit_JcCommonLabels, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_WIDTH_LABEL), " Width: "),
        set(fld(this, f_HEIGHT_LABEL), " Height: "),
        set(fld(this, f_END_LABEL), "End: "),
        set(fld(this, f_TOTAL_LABEL), "Total: "),
        set(fld(this, f_INDEX_LABEL), "index: "),
        set(fld(this, f_START_LABEL), "Start: "),
        set(fld(this, f_COMMAND_LABEL), "Command: "),
        set(fld(this, f_NAME_LABEL), "Name: "),
        set(fld(this, f_START), fld(this, f_START_LABEL)),
        set(fld(this, f_ELAPSED), " Elapsed: "),
        set(fld(this, f_CURRENT), " Current: "),
        set(fld(this, f_NEXT), "Next"),
        set(fld(this, f_ITEM_LABEL), "Item: "),
        set(fld(this, f_RESULT_), "Result: "),
        set(fld(this, f_COLON_SEP), ": ")]).

    
jmethod('JcCommonLabels', s, jm_getInstance, [],
    [nop,
        ret(sf('JcCommonLabels', 'instance'))]).

