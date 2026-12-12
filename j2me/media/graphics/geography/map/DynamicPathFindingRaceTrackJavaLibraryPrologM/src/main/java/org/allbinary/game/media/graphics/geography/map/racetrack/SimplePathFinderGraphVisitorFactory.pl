% Generated Code Do Not Modify

jclass('JcSimplePathFinderGraphVisitorFactory', 'JcPathFinderGraphVisitorFactoryBase', [], [f_edgeMinimum = 0, f_minPathWeight = 0, f_maxPathWeight = 0], [], 'org.allbinary.game.media.graphics.geography.map.racetrack', class).

jmethod('JcSimplePathFinderGraphVisitorFactory', s, jclinit, [],
    [nop,
        do(scall('JcPathFinderGraphVisitorFactoryBase', jclinit, []))]).

    
jmethod('JcSimplePathFinderGraphVisitorFactory', s, jnew, [l_edgeMinimum, l_minPathWeight, l_maxPathWeight],
    [ret(alloc('JcSimplePathFinderGraphVisitorFactory', jinit_JcSimplePathFinderGraphVisitorFactory, [l_edgeMinimum, l_minPathWeight, l_maxPathWeight], false))]).

jmethod('JcSimplePathFinderGraphVisitorFactory', i, jinit_JcSimplePathFinderGraphVisitorFactory, [l_edgeMinimum, l_minPathWeight, l_maxPathWeight],
    [nop,
        do(nv(this, 'JcPathFinderGraphVisitorFactoryBase', jinit_JcPathFinderGraphVisitorFactoryBase, [])),
        set(fld(this, f_edgeMinimum), l_edgeMinimum),
        set(fld(this, f_minPathWeight), l_minPathWeight),
        set(fld(this, f_maxPathWeight), l_maxPathWeight)]).

    
jmethod('JcSimplePathFinderGraphVisitorFactory', i, jm_getInstance, [l_geographicMapInterface],
    [nop,
        if(any([and(ne(l_geographicMapInterface, null), not(inst(l_geographicMapInterface, 'JcBasicGeographicMap')))]), [ret(sup(this, 'JcPathFinderGraphVisitorFactoryBase', jm_getInstance, [l_geographicMapInterface]))], []),
        ret(new('JcBasePathFinderGraphVisitor', [l_geographicMapInterface, fld(this, f_edgeMinimum), fld(this, f_minPathWeight), fld(this, f_maxPathWeight)]))]).

