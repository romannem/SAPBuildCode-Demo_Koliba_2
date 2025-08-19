/* checksum : c30093f438daa73cc45a4cba1192d699 */
@cds.external : true
@m.IsDefaultEntityContainer : 'true'
@sap.message.scope.supported : 'true'
@sap.supported.formats : 'atom json xlsx'
service YY1_BUSINESSPARTNERS_CDS {
  @cds.external : true
  @cds.persistence.skip : true
  @sap.creatable : 'false'
  @sap.updatable : 'false'
  @sap.deletable : 'false'
  @sap.content.version : '1'
  @sap.label : 'BusinessPartnersBaseCds'
  entity YY1_BusinessPartnersBaseCd {
    @sap.display.format : 'UpperCase'
    @sap.required.in.filter : 'false'
    @sap.text : 'BusinessPartnerName'
    @sap.label : 'Business Partner'
    @sap.quickinfo : 'Business Partner Number'
    key BusinessPartner : String(10) not null;
    @sap.required.in.filter : 'false'
    @sap.label : 'Business Partner Name'
    BusinessPartnerName : String(81);
  };
};

