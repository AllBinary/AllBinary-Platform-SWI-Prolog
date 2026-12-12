% Generated Code Do Not Modify

jclass('JcSelectedRTSLayersPlayerGameInputProcessor', 'JcGameInputProcessor', [], [f_selectedRTSLayersPlayerGameInput = null], [], 'org.allbinary.game.input', class).

jmethod('JcSelectedRTSLayersPlayerGameInputProcessor', s, jclinit, [],
    [nop,
        do(scall('JcGameInputProcessor', jclinit, []))]).

    
jmethod('JcSelectedRTSLayersPlayerGameInputProcessor', s, jnew, [l_selectedRTSLayersPlayerGameInput],
    [ret(alloc('JcSelectedRTSLayersPlayerGameInputProcessor', jinit_JcSelectedRTSLayersPlayerGameInputProcessor, [l_selectedRTSLayersPlayerGameInput], false))]).

jmethod('JcSelectedRTSLayersPlayerGameInputProcessor', i, jinit_JcSelectedRTSLayersPlayerGameInputProcessor, [l_selectedRTSLayersPlayerGameInput],
    [nop,
        do(nv(this, 'JcGameInputProcessor', jinit_JcGameInputProcessor, [])),
        set(fld(this, f_selectedRTSLayersPlayerGameInput), l_selectedRTSLayersPlayerGameInput)]).

