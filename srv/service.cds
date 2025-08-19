using { Demo_Koliba_2 as my } from '../db/schema.cds';

@path : '/service/demo_Koliba_2'
service demo_Koliba_2Srv
{
    @odata.draft.enabled
    entity Tankers as
        projection on my.Tankers;

    entity Purchases as
        projection on my.Purchases;

    @cds.redirection.target
    entity BusinessPartner as
        projection on my.BusinessPartner;
}

annotate demo_Koliba_2Srv with @requires :
[
    'authenticated-user'
];
