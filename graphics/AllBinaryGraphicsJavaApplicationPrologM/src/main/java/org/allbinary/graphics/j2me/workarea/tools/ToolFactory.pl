% Generated Code Do Not Modify

jclass('JcToolFactory', 'JObject', [], [f_logUtil = null, f_commonStrings = null, f_selectedTool = null, f_tool = null, f_SELECTED_LABEL = null], ['instance' = null], 'org.allbinary.graphics.j2me.workarea.tools', class).

jmethod('JcToolFactory', s, jclinit, [],
    [nop,
        set(sf('JcToolFactory', 'instance'), new('JcToolFactory', []))]).

jmethod('JcToolFactory', s, jnew, [],
    [ret(alloc('JcToolFactory', jinit_JcToolFactory, [], false))]).

jmethod('JcToolFactory', i, jinit_JcToolFactory, [],
    [do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_logUtil), scall('JcLogUtil', jm_getInstance, [])),
        set(fld(this, f_commonStrings), scall('JcCommonStrings', jm_getInstance, [])),
        set(fld(this, f_selectedTool), null),
        set(fld(this, f_tool), null),
        set(fld(this, f_SELECTED_LABEL), "Selected: ")]).

    
jmethod('JcToolFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcToolFactory', 'instance'))]).

    
jmethod('JcToolFactory', i, jm_setSelectedTool, [l_tool],
    [nop,
        try([
            do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, [cat(str(fld(this, f_SELECTED_LABEL)), str(l_tool))])),
            set(fld(this, f_tool), l_tool)], [c(['JcException'], l_e, [
            do(send(fld(this, f_logUtil), jm_put, [fld(fld(this, f_commonStrings), f_EXCEPTION), this, "setSelectionTool", l_e]))])], none)]).

    
jmethod('JcToolFactory', i, jm_getSelectedToolFactory, [],
    [nop,
        do(send(scall('JcStatusFactory', jm_getInstance, []), jm_setStatus, [cat(str("Tool In Use: "), str(fld(this, f_tool)))])),
        if(ne(fld(this, f_tool), null), [
            set(fld(this, f_selectedTool), send(scall('JcGraphicItemFactory', jm_getInstance, []), jm_getInstance, [fld(this, f_tool)])),
            do(send(fld(this, f_logUtil), jm_putF, [cat(str("New Tool: "), str(fld(this, f_selectedTool))), this, "getSelectedToolFactory"])),
            ret(fld(this, f_selectedTool))], [
            ret(null)])]).

