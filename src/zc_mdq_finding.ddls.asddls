@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Bulgular (UI)'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@UI.headerInfo: { typeName: 'Bulgu', typeNamePlural: 'Bulgular',
                  title: { value: 'ObjectId' },
                  description: { value: 'ObjectName' } }
define view entity ZC_MDQ_Finding
  as select from ZI_MDQ_Finding
{
      @UI.hidden: true
  key CheckId,
      @UI.lineItem: [{ position: 10, label: 'Nesne no' }]
  key ObjectId,
      @UI.lineItem: [{ position: 20, label: 'Ad' }]
      ObjectName,
      @UI.lineItem: [{ position: 30, label: 'Nesne tipi' }]
      ObjectType,
      @UI.lineItem: [{ position: 40, label: 'Sorun' }]
      ProblemText
}
