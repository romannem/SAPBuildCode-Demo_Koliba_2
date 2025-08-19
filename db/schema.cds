namespace Demo_Koliba_2;

using { YY1_BUSINESSPARTNERS_CDS } from '../srv/external/YY1_BUSINESSPARTNERS_CDS.cds';

using
{
    cuid,
    managed
}
from '@sap/cds/common';

entity Tankers : cuid, managed
{
    ecv : String(8);
    tankNumber : String(20);
    date : Date;
    driver : String(30);
    route : String(50);
    ObjemCelkom : Integer default 0;
    line : String(50);
    purchases : Composition of many Purchases on purchases.tanker = $self;
}

entity Purchases : cuid
{
    customer : String(10);
    name : String(30);
    description : String(30);
    objem : Integer;
    fat : Integer;
    protein : Integer;
    col1 : Integer;
    col2 : Integer;
    col3 : Integer;
    tanker : Association to one Tankers;
}

annotate Purchases with @assert.unique :
{
    customer : [ customer ],
};

@cds.redirection.target
entity BusinessPartner as
    projection on YY1_BUSINESSPARTNERS_CDS.YY1_BusinessPartnersBaseCd;
