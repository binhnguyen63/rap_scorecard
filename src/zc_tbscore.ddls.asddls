@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZTBSCORE'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_TBSCORE
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_TBSCORE
  association [1..1] to ZR_TBSCORE as _BaseEntity on $projection.SCOREID = _BaseEntity.SCOREID
{
  key ScoreID,
  BusinessPartner,
  SupplierName,
  Country,
  City,
  Score,
  RiskLevel,
  Notes,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  _BaseEntity
}
