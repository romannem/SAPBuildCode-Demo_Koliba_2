sap.ui.define(['sap/fe/test/ObjectPage'], function(ObjectPage) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ObjectPage(
        {
            appId: 'demokoliba2.kolibademo2',
            componentId: 'TankersObjectPage',
            contextPath: '/Tankers'
        },
        CustomPageDefinitions
    );
});