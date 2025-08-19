using { demo_Koliba_2Srv } from '../srv/service.cds';

annotate demo_Koliba_2Srv.Tankers with @UI.HeaderInfo: { TypeName: 'Tanker', TypeNamePlural: 'Tankers' };
annotate demo_Koliba_2Srv.Tankers with @UI.DataPoint #ecv: {
  Value: ecv,
  Title: 'Ecv',
};
annotate demo_Koliba_2Srv.Tankers with @UI.DataPoint #tankNumber: {
  Value: tankNumber,
  Title: 'Číslo tanku',
};
annotate demo_Koliba_2Srv.Tankers with @UI.DataPoint #date: {
  Value: date,
  Title: 'Dátum',
};
annotate demo_Koliba_2Srv.Tankers with {
  ecv @title: 'Ecv';
  tankNumber @title: 'Číslo tanku';
  date @title: 'Dátum';
  driver @title: 'Vodič';
  route @title: 'Trasa';
  totalVolume @title: 'ObjemTotal';
  line @title: 'Linka';
  createdAt @title: 'Created At';
  createdBy @title: 'Created By';
  modifiedAt @title: 'Modified At';
  modifiedBy @title: 'Modified By'
};

annotate demo_Koliba_2Srv.Tankers with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: ecv },
 { $Type: 'UI.DataField', Value: tankNumber },
 { $Type: 'UI.DataField', Value: date },
 { $Type: 'UI.DataField', Value: driver },
 { $Type: 'UI.DataField', Value: route },
 { $Type: 'UI.DataField', Value: totalVolume },
 { $Type: 'UI.DataField', Value: line }
];

annotate demo_Koliba_2Srv.Tankers with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: ecv },
 { $Type: 'UI.DataField', Value: tankNumber },
 { $Type: 'UI.DataField', Value: date },
 { $Type: 'UI.DataField', Value: driver },
 { $Type: 'UI.DataField', Value: route },
 { $Type: 'UI.DataField', Value: ObjemCelkom },
 { $Type: 'UI.DataField', Value: line },
 { $Type: 'UI.DataField', Value: createdAt },
 { $Type: 'UI.DataField', Value: createdBy },
 { $Type: 'UI.DataField', Value: modifiedAt },
 { $Type: 'UI.DataField', Value: modifiedBy }
  ]
};

annotate demo_Koliba_2Srv.Tankers with {
  purchases @Common.Label: 'Nákupy'
};

annotate demo_Koliba_2Srv.Tankers with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#ecv' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#tankNumber' },
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#date' }
];

annotate demo_Koliba_2Srv.Tankers with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' },
  { $Type : 'UI.ReferenceFacet', ID : 'Purchases', Target : 'purchases/@UI.LineItem' }
];

annotate demo_Koliba_2Srv.Purchases with @UI.HeaderInfo: { TypeName: 'Nákup', TypeNamePlural: 'Nákupy', Title: { Value: customer } };
annotate demo_Koliba_2Srv.Purchases with {
  ID @UI.Hidden @Common.Text: { $value: customer, ![@UI.TextArrangement]: #TextOnly }
};
annotate demo_Koliba_2Srv.Purchases with @UI.Identification: [{ Value: customer }];
annotate demo_Koliba_2Srv.Purchases with {
  tanker @Common.ValueList: {
    CollectionPath: 'Tankers',
    Parameters    : [
      {
        $Type            : 'Common.ValueListParameterInOut',
        LocalDataProperty: tanker_ID, 
        ValueListProperty: 'ID'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'ecv'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'tankNumber'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'date'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'driver'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'route'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'totalVolume'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'line'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'createdBy'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedAt'
      },
      {
        $Type            : 'Common.ValueListParameterDisplayOnly',
        ValueListProperty: 'modifiedBy'
      },
    ],
  }
};
annotate demo_Koliba_2Srv.Purchases with @UI.DataPoint #name: {
  Value: name,
  Title: 'Meno',
};
annotate demo_Koliba_2Srv.Purchases with {
  customer @title: 'customer';
  name @title: 'Meno';
  description @title: 'Popis';
  objem @title: 'Objem';
  fat @title: 'Tuk';
  protein @title: 'Protein';
  col1 @title: 'Col1';
  col2 @title: 'Col2';
  col3 @title: 'Col3'
};

annotate demo_Koliba_2Srv.Purchases with @UI.LineItem: [
 { $Type: 'UI.DataField', Value: customer },
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: objem },
 { $Type: 'UI.DataField', Value: fat },
 { $Type: 'UI.DataField', Value: protein },
 { $Type: 'UI.DataField', Value: col1 },
 { $Type: 'UI.DataField', Value: col2 },
 { $Type: 'UI.DataField', Value: col3 }
];

annotate demo_Koliba_2Srv.Purchases with @UI.FieldGroup #Main: {
  $Type: 'UI.FieldGroupType', Data: [
 { $Type: 'UI.DataField', Value: customer },
 { $Type: 'UI.DataField', Value: name },
 { $Type: 'UI.DataField', Value: description },
 { $Type: 'UI.DataField', Value: volume },
 { $Type: 'UI.DataField', Value: fat },
 { $Type: 'UI.DataField', Value: protein },
 { $Type: 'UI.DataField', Value: col1 },
 { $Type: 'UI.DataField', Value: col2 },
 { $Type: 'UI.DataField', Value: col3 }
  ]
};

annotate demo_Koliba_2Srv.Purchases with {
  tanker @Common.Label: 'Tanker'
};

annotate demo_Koliba_2Srv.Purchases with @UI.HeaderFacets: [
 { $Type : 'UI.ReferenceFacet', Target : '@UI.DataPoint#name' }
];

annotate demo_Koliba_2Srv.Purchases with @UI.Facets: [
  { $Type: 'UI.ReferenceFacet', ID: 'Main', Label: 'General Information', Target: '@UI.FieldGroup#Main' }
];

annotate demo_Koliba_2Srv.Purchases with @UI.SelectionFields: [
  tanker_ID
];

