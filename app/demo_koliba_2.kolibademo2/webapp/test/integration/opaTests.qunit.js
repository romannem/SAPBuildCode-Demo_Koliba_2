sap.ui.require(
    [
        'sap/fe/test/JourneyRunner',
        'demokoliba2/kolibademo2/test/integration/FirstJourney',
		'demokoliba2/kolibademo2/test/integration/pages/TankersList',
		'demokoliba2/kolibademo2/test/integration/pages/TankersObjectPage'
    ],
    function(JourneyRunner, opaJourney, TankersList, TankersObjectPage) {
        'use strict';
        var JourneyRunner = new JourneyRunner({
            // start index.html in web folder
            launchUrl: sap.ui.require.toUrl('demokoliba2/kolibademo2') + '/index.html'
        });

       
        JourneyRunner.run(
            {
                pages: { 
					onTheTankersList: TankersList,
					onTheTankersObjectPage: TankersObjectPage
                }
            },
            opaJourney.run
        );
    }
);