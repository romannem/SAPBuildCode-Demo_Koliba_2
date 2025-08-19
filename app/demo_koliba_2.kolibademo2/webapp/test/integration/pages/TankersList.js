sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'demokoliba2.kolibademo2',
            componentId: 'TankersList',
            contextPath: '/Tankers'
        },
        CustomPageDefinitions
    );
});