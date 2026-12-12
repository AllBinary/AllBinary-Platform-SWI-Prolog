% Generated Code Do Not Modify

jclass('JcGameInputProcessorUtil', 'JObject', [], [], [], 'org.allbinary.game.input', class).

jmethod('JcGameInputProcessorUtil', s, jclinit, [],
    [nop]).

jmethod('JcGameInputProcessorUtil', s, jnew, [],
    [ret(alloc('JcGameInputProcessorUtil', jinit_JcGameInputProcessorUtil, [], false))]).

jmethod('JcGameInputProcessorUtil', i, jinit_JcGameInputProcessorUtil, [],
    [do(nv(this, 'JObject', jinit_JObject, []))]).

    
jmethod('JcGameInputProcessorUtil', s, jm_init, [l_inputProcessorArray],
    [nop,
        local(l_noInputProcessor, scall('JcGameInputProcessor', jm_getInstance, [])),
        local(l_total, fld(scall('JcInputFactory', jm_getInstance, []), f_MAX)),
        for([local(l_index, 0)], cmp(lt, l_index, l_total), [do(pre(l_index, i, 1))], [
            local(l_inputProcessorCanBeNull, idx(l_inputProcessorArray, l_index)),
            if(eq(l_inputProcessorCanBeNull, null), [
                set(idx(l_inputProcessorArray, l_index), l_noInputProcessor)], [])])]).

