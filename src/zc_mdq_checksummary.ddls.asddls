@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Kontrol özeti (UI)'
@UI.headerInfo: { typeName: 'Kontrol', typeNamePlural: 'Kontroller',
                  title: { value: 'ProblemText' },
                  description: { value: 'ObjectType' } }
define view entity ZC_MDQ_CheckSummary
  as select from ZI_MDQ_CheckSummary
  association [0..*] to ZC_MDQ_Finding as _Finding
    on $projection.CheckId = _Finding.CheckId
{
      @UI.facet: [
        { id: 'Info', purpose: #STANDARD, type: #FIELDGROUP_REFERENCE,
          label: 'Kontrol bilgisi', position: 10, targetQualifier: 'Info' },
        { id: 'Findings', purpose: #STANDARD, type: #LINEITEM_REFERENCE,
          label: 'Sorunlu kayıtlar', position: 20, targetElement: '_Finding' } ]
      @UI.lineItem: [{ position: 10, label: 'Kontrol' }]
      @UI.selectionField: [{ position: 10 }]
  key CheckId,
      @UI.lineItem: [{ position: 20, label: 'Nesne tipi' }]
      @UI.selectionField: [{ position: 20 }]
      ObjectType,
      @UI.lineItem: [{ position: 30, label: 'Sorun' }]
      ProblemText,
      @UI.lineItem: [{ position: 40, label: 'Bulgu sayısı', criticality: 'Criticality' }]
      @UI.fieldGroup: [{ qualifier: 'Info', position: 20, label: 'Bulgu sayısı', criticality: 'Criticality' }]
      FindingCount,
      @UI.hidden: true
      Severity,
      @UI.lineItem: [{ position: 50, label: 'Önem' }]
      @UI.fieldGroup: [{ qualifier: 'Info', position: 10, label: 'Önem' }]
      SeverityText, 
      @UI.fieldGroup: [{ qualifier: 'Info', position: 30, label: 'Nasıl düzeltilir?' }]
      FixHint,
      @UI.hidden: true
      Criticality,
      _Finding
}
