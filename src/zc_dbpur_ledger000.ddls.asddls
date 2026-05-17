@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZDBPUR_LEDGER000'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_DBPUR_LEDGER000
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_DBPUR_LEDGER000
  association [1..1] to ZR_DBPUR_LEDGER000 as _BaseEntity on $projection.VALUATIONCLASS = _BaseEntity.VALUATIONCLASS and $projection.PURCHASELEDGER = _BaseEntity.PURCHASELEDGER
{
  key ValuationClass,
  key PurchaseLedger,
  @Semantics: {
    User.Createdby: true
  }
  LocalCreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  LocalCreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LocalLastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  _BaseEntity
}
