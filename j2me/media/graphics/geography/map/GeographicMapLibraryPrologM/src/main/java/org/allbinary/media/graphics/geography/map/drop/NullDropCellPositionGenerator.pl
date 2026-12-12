% Generated Code Do Not Modify

jclass('JcNullDropCellPositionGenerator', 'JcBaseDropCellPositionGenerator', [], [], ['instance' = null], 'org.allbinary.media.graphics.geography.map.drop', class).

jmethod('JcNullDropCellPositionGenerator', s, jclinit, [],
    [nop,
        do(scall('JcBaseDropCellPositionGenerator', jclinit, [])),
        set(sf('JcNullDropCellPositionGenerator', 'instance'), new('JcNullDropCellPositionGenerator', []))]).

jmethod('JcNullDropCellPositionGenerator', s, jnew, [],
    [ret(alloc('JcNullDropCellPositionGenerator', jinit_JcNullDropCellPositionGenerator, [], false))]).

jmethod('JcNullDropCellPositionGenerator', i, jinit_JcNullDropCellPositionGenerator, [],
    [do(nv(this, 'JcBaseDropCellPositionGenerator', jinit_JcBaseDropCellPositionGenerator, []))]).

    
jmethod('JcNullDropCellPositionGenerator', s, jm_getInstance, [],
    [nop,
        ret(sf('JcNullDropCellPositionGenerator', 'instance'))]).

