using demo_Koliba_2Srv as service from '../../srv/service';
using from '../annotations';

annotate service.Tankers with @(
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Value : ecv,
        },
        {
            $Type : 'UI.DataField',
            Value : tankNumber,
        },
        {
            $Type : 'UI.DataField',
            Value : date,
        },
        {
            $Type : 'UI.DataField',
            Value : driver,
        },
        {
            $Type : 'UI.DataField',
            Value : route,
        },
        {
            $Type : 'UI.DataField',
            Value : line,
        },
        {
            $Type : 'UI.DataField',
            Value : ObjemCelkom,
        },
    ]
);

annotate service.BusinessPartner with @(
    UI.PresentationVariant #vh_Purchases_customer : {
        $Type : 'UI.PresentationVariantType',
        SortOrder : [
            {
                $Type : 'Common.SortOrderType',
                Property : BusinessPartner,
                Descending : false,
            },
        ],
    }
);

annotate service.BusinessPartner with {
    BusinessPartner @(
        Common.Text : BusinessPartnerName,
        Common.Text.@UI.TextArrangement : #TextFirst,
        )};

annotate service.Purchases with {
    
};


annotate service.Purchases with {
    customer @(
        Common.ValueList : {
            $Type : 'Common.ValueListType',
            CollectionPath : 'BusinessPartner',
            Parameters : [
                {
                    $Type : 'Common.ValueListParameterInOut',
                    LocalDataProperty : customer,
                    ValueListProperty : 'BusinessPartner',
                },
            ],
            Label : 'Customer',
        },
        Common.ValueListWithFixedValues : true,
)};

