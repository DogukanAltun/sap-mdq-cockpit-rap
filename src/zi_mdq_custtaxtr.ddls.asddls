@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Türk müşteri vergi numaraları'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_MDQ_CustTaxTR
  as select from I_Customer as Cust
    inner join I_Businesspartnertaxnumber as Tax
      on Tax.BusinessPartner = Cust.Customer
{
  key Cust.Customer,
  key Tax.BPTaxType,
      Cust.CustomerName,
      Tax.BPTaxNumber,
      length( Tax.BPTaxNumber ) as TaxNumberLength
}
where Cust.Country   = 'TR'
  and Tax.BPTaxType  = 'TR2'
