@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZCIT_BOOK_MASTER'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_CIT_BOOK_MASTER
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_CIT_BOOK_MASTER
  association [1..1] to ZR_CIT_BOOK_MASTER as _BaseEntity on $projection.BOOKID = _BaseEntity.BOOKID
{
  key BookID,
  Title,
  Author,
  Category,
  Publisher,
  PubYear,
  Isbn,
  AvailableQty,
  ShelfLocation,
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
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
