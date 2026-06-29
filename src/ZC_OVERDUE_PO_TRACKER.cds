@AbapCatalog.sqlViewName: 'ZV_OVERDUE_PO'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Overdue PO Tracker - Havmor MM'

@OData.publish: true

define view ZC_OVERDUE_PO_TRACKER
  as select from ekko as po
  inner join ekpo as item
    on po.ebeln = item.ebeln
  inner join eket as schedule
    on item.ebeln = schedule.ebeln
    and item.ebelp = schedule.ebelp
{
  po.ebeln        as PurchaseOrder,
  po.lifnr        as Vendor,
  po.bedat        as PODate,
  item.ebelp      as LineItem,
  item.matnr      as Material,
  item.menge      as OrderQuantity,
  item.meins      as Unit,
  item.netpr      as NetPrice,
  schedule.eindt  as ScheduledDeliveryDate,
  schedule.menge  as ScheduledQuantity,
  schedule.wemng  as DeliveredQuantity,

  -- Days overdue calculation
  $session.system_date as TodayDate,

  case
    when schedule.wemng >= schedule.menge
    then 'DELIVERED'
    when schedule.eindt < $session.system_date
    then 'OVERDUE'
    else 'ON-TRACK'
  end as DeliveryStatus,

  -- Overdue days
  $session.system_date - schedule.eindt as OverdueDays

}
where
  po.loekz = ''
  and item.loekz = ''
  and schedule.wemng < schedule.menge
