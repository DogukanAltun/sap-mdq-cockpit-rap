@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'MDQ - Bulgu takibi'
@UI.headerInfo: { typeName: 'Bulgu', typeNamePlural: 'Bulgular',
                  title: { value: 'ObjectName' },
                  description: { value: 'ProblemText' } }
define root view entity ZC_MDQ_FindTP
  provider contract transactional_query
  as projection on ZR_MDQ_FindTP
{
      @UI.facet: [{ id: 'Main', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE,
                    label: 'Bulgu', position: 10 }]
      @UI.lineItem: [ { position: 10, label: 'Kontrol' },
                      { type: #FOR_ACTION, dataAction: 'assignToMe',     label: 'Üstlen' },
                      { type: #FOR_ACTION, dataAction: 'markOutOfScope', label: 'Kapsam dışı' },
                      { type: #FOR_ACTION, dataAction: 'addNote',        label: 'Not ekle' } ]
      @UI.identification: [ { position: 10, label: 'Kontrol' },
                            { type: #FOR_ACTION, dataAction: 'assignToMe',     label: 'Üstlen' },
                            { type: #FOR_ACTION, dataAction: 'markOutOfScope', label: 'Kapsam dışı' },
                            { type: #FOR_ACTION, dataAction: 'addNote',        label: 'Not ekle' } ]
      @UI.selectionField: [{ position: 10 }]
  key CheckId,
      @UI.lineItem: [{ position: 20, label: 'Nesne no' }]
      @UI.identification: [{ position: 20, label: 'Nesne no' }]
  key ObjectId,
      @UI.lineItem: [{ position: 30, label: 'Ad' }]
      ObjectName,
      @UI.lineItem: [{ position: 40, label: 'Nesne tipi' }]
      @UI.selectionField: [{ position: 20 }]
      ObjectType,
      @UI.lineItem: [{ position: 50, label: 'Sorun' }]
      @UI.identification: [{ position: 30, label: 'Sorun' }]
      ProblemText,
      @UI.selectionField: [{ position: 30 }]
      Status,
      @UI.lineItem: [{ position: 60, label: 'Durum', criticality: 'StatusCriticality' }]
      @UI.identification: [{ position: 40, label: 'Durum', criticality: 'StatusCriticality' }]
      StatusText,
      @UI.hidden: true
      StatusCriticality,
      @UI.lineItem: [{ position: 70, label: 'Sorumlu' }]
      @UI.identification: [{ position: 50, label: 'Sorumlu' }]
      @UI.selectionField: [{ position: 40 }]
      Responsible,
      @UI.identification: [{ position: 60, label: 'Not' }]
      Note,
      @UI.identification: [{ position: 70, label: 'İlk görülme' }]
      FirstSeen,
      @UI.identification: [{ position: 80, label: 'Kapanış' }]
      ClosedAt,
      LocalLastChangedAt
}
