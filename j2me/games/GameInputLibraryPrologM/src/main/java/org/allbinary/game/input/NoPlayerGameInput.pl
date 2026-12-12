% Generated Code Do Not Modify

jclass('JcNoPlayerGameInput', 'JcPlayerGameInput', [], [], ['SINGLETON' = null], 'org.allbinary.game.input', class).

jmethod('JcNoPlayerGameInput', s, jclinit, [],
    [nop,
        do(scall('JcPlayerGameInput', jclinit, [])),
        set(sf('JcNoPlayerGameInput', 'SINGLETON'), new('JcNoPlayerGameInput', []))]).

    
jmethod('JcNoPlayerGameInput', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNoPlayerGameInput', 'SINGLETON'))]).

    
jmethod('JcNoPlayerGameInput', s, jnew, [],
    [ret(alloc('JcNoPlayerGameInput', jinit_JcNoPlayerGameInput, [], false))]).

jmethod('JcNoPlayerGameInput', i, jinit_JcNoPlayerGameInput, [],
    [nop,
        do(nv(this, 'JcPlayerGameInput', jinit_JcPlayerGameInput, [new('JcBasicArrayListD', []), new('JcBasicArrayListD', []), neg(i, 1)]))]).

    
jmethod('JcNoPlayerGameInput', i, jm_onDownGameKeyEvent, [l_gameKeyEvent],
    [nop,
        if(any([and(ne(l_gameKeyEvent, null), not(inst(l_gameKeyEvent, 'JcGameKeyEvent')))]), [ret(sup(this, 'JcPlayerGameInput', jm_onDownGameKeyEvent, [l_gameKeyEvent]))], [])]).

    
jmethod('JcNoPlayerGameInput', i, jm_onUpGameKeyEvent, [l_gameKeyEvent],
    [nop,
        if(any([and(ne(l_gameKeyEvent, null), not(inst(l_gameKeyEvent, 'JcGameKeyEvent')))]), [ret(sup(this, 'JcPlayerGameInput', jm_onUpGameKeyEvent, [l_gameKeyEvent]))], [])]).

