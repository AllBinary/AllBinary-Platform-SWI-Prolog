% Generated Code Do Not Modify

jclass('JcAnalogLocationInputFactory', 'JObject', [], [f_list = null], ['instance' = null], 'org.allbinary.game.input.analog', class).

jmethod('JcAnalogLocationInputFactory', s, jclinit, [],
    [nop,
        set(sf('JcAnalogLocationInputFactory', 'instance'), new('JcAnalogLocationInputFactory', []))]).

    
jmethod('JcAnalogLocationInputFactory', s, jm_getInstance, [],
    [nop,
        ret(sf('JcAnalogLocationInputFactory', 'instance'))]).

    
jmethod('JcAnalogLocationInputFactory', s, jnew, [],
    [ret(alloc('JcAnalogLocationInputFactory', jinit_JcAnalogLocationInputFactory, [], false))]).

jmethod('JcAnalogLocationInputFactory', i, jinit_JcAnalogLocationInputFactory, [],
    [nop,
        do(nv(this, 'JObject', jinit_JObject, [])),
        set(fld(this, f_list), new('JcBasicArrayListD', []))]).

    
jmethod('JcAnalogLocationInputFactory', i, jm_addPlayer, [l_playerInputId],
    [nop,
        local(l_analogLocationInput, sf('JcAnalogLocationInput', 'NULL_ANALOG_LOCATION_INPUT')),
        if(cmp(lt, l_playerInputId, send(fld(this, f_list), jm_size, [])), [
            set(l_analogLocationInput, send(fld(this, f_list), jm_get, [l_playerInputId]))], []),
        if(eq(l_analogLocationInput, sf('JcAnalogLocationInput', 'NULL_ANALOG_LOCATION_INPUT')), [
            set(l_analogLocationInput, new('JcAnalogLocationInput', [l_playerInputId])),
            do(send(fld(this, f_list), jm_add, [l_analogLocationInput]))], [])]).

    
jmethod('JcAnalogLocationInputFactory', i, jm_getInstanceForPlayer, [l_playerInputId],
    [nop,
        ret(send(fld(this, f_list), jm_get, [l_playerInputId]))]).

    
jmethod('JcAnalogLocationInputFactory', i, jm_getList, [],
    [nop,
        ret(fld(this, f_list))]).

