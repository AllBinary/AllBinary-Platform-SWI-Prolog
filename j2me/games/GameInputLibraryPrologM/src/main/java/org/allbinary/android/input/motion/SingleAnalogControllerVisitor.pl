% Generated Code Do Not Modify

jclass('JcSingleAnalogControllerVisitor', 'JcAnalogControllerVisitor', [], [f_playerInputId = 0], [], 'org.allbinary.android.input.motion', class).

jmethod('JcSingleAnalogControllerVisitor', s, jclinit, [],
    [nop,
        do(scall('JcAnalogControllerVisitor', jclinit, []))]).

    
jmethod('JcSingleAnalogControllerVisitor', s, jnew, [l_playerInputId],
    [ret(alloc('JcSingleAnalogControllerVisitor', jinit_JcSingleAnalogControllerVisitor, [l_playerInputId], false))]).

jmethod('JcSingleAnalogControllerVisitor', i, jinit_JcSingleAnalogControllerVisitor, [l_playerInputId],
    [nop,
        do(nv(this, 'JcAnalogControllerVisitor', jinit_JcAnalogControllerVisitor, [])),
        set(fld(this, f_playerInputId), l_playerInputId)]).

    
jmethod('JcSingleAnalogControllerVisitor', i, jm_process, [l_allbinaryLayerManager, l_analogLocationInputProcessor],
    [nop,
        if(any([and(ne(l_allbinaryLayerManager, null), not(inst(l_allbinaryLayerManager, 'JcAllBinaryLayerManager'))), and(ne(l_analogLocationInputProcessor, null), not(inst(l_analogLocationInputProcessor, 'JcAnalogLocationInputProcessor')))]), [ret(sup(this, 'JcAnalogControllerVisitor', jm_process, [l_allbinaryLayerManager, l_analogLocationInputProcessor]))], []),
        local(l_analogLocationInput, send(scall('JcAnalogLocationInputFactory', jm_getInstance, []), jm_getInstanceForPlayer, [fld(this, f_playerInputId)])),
        do(send(l_analogLocationInputProcessor, jm_process, [l_allbinaryLayerManager, l_analogLocationInput]))]).

