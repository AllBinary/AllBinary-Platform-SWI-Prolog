% Generated Code Do Not Modify

jclass('JcHtmlForm', 'JObject', [], [f_FORMBEGIN = null, f_END = null, f_FORMEND = null, f_ACTION = null, f_GET = null, f_POST = null, f_METHODS = null, f_METHOD = null, f_method = null, f_action = null, f_inputs = null], [], 'org.allbinary.logic.visual.dhtml.html', class).

jmethod('JcHtmlForm', s, jclinit, [],
    [nop]).

    
jmethod('JcHtmlForm', s, jnew, [l_action],
    [ret(alloc('JcHtmlForm', jinit_JcHtmlForm, [l_action], false))]).

jmethod('JcHtmlForm', i, jinit_JcHtmlForm, [l_action],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_FORMBEGIN), "<form "),
        set(fld(this, f_END), ">"),
        set(fld(this, f_FORMEND), "</form>"),
        set(fld(this, f_ACTION), jesc("ACTION=\\\"")),
        set(fld(this, f_GET), jesc("GET\\\"")),
        set(fld(this, f_POST), jesc("POST\\\"")),
        set(fld(this, f_METHODS), arr([fld(this, f_GET), fld(this, f_POST)])),
        set(fld(this, f_METHOD), jesc("METHOD=\\\"")),
        set(fld(this, f_action), l_action),
        set(fld(this, f_inputs), new('JcBasicArrayListD', []))]).

    
jmethod('JcHtmlForm', i, jm_setPost, [],
    [nop,
        set(fld(this, f_method), fld(this, f_POST))]).

    
jmethod('JcHtmlForm', i, jm_setGet, [],
    [nop,
        set(fld(this, f_method), fld(this, f_GET))]).

    
jmethod('JcHtmlForm', i, jm_addInput, [l_htmlInput],
    [nop,
        do(send(fld(this, f_inputs), jm_add, [l_htmlInput]))]).

    
jmethod('JcHtmlForm', i, jm_addTable, [l_htmlTable],
    [nop,
        do(send(fld(this, f_inputs), jm_add, [l_htmlTable]))]).

    
jmethod('JcHtmlForm', i, jm_toString, [],
    [nop,
        local(l_stringUtil, scall('JcStringUtil', jm_getInstance, [])),
        local(l_result, fld(l_stringUtil, f_EMPTY_STRING)),
        local(l_inputArray, send(fld(this, f_inputs), jm_toArray, [])),
        local(l_inputSize, alen(l_inputArray)),
        set(l_result, fld(this, f_FORMBEGIN)),
        set(l_result, cat(str(l_result), str(fld(this, f_METHOD)))),
        set(l_result, cat(str(l_result), str(fld(this, f_method)))),
        set(l_result, cat(str(l_result), str(jesc("\\\" ")))),
        set(l_result, cat(str(l_result), str(fld(this, f_ACTION)))),
        set(l_result, cat(str(l_result), str(fld(this, f_action)))),
        set(l_result, cat(str(l_result), str(jesc("\\\" ")))),
        set(l_result, cat(str(l_result), str(fld(this, f_END)))),
        for([local(l_i, 0)], cmp(lt, l_i, l_inputSize), [do(pre(l_i, i, 1))], [
            set(l_result, cat(str(l_result), str(send(idx(l_inputArray, l_i), jm_toString, [])))),
            set(l_result, cat(str(l_result), str(" ")))]),
        set(l_result, cat(str(l_result), str(fld(this, f_FORMEND)))),
        ret(l_result)]).

