@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Inventory Aging Report'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZMM_INVAGE_REP1
  with parameters
    P_DisplayCurrency : abap.cuky,   
    P_D30             : abap.dats,
    P_D60             : abap.dats,
    P_D90             : abap.dats,
    P_D120            : abap.dats,
    P_D180            : abap.dats,
    P_D360            : abap.dats,
    P_D730            : abap.dats  
  as select from I_Product            as a
    inner join   I_ProductDescription as b     on  b.Product  = b.Product
                                               and b.Language = 'E'
    inner join I_ProductGroupText_2  as d on d.ProductGroup = a.ProductGroup    
                                          and b.Language = 'E'                                                         
    inner join   I_StockQuantityCurrentValue_2(
                 P_DisplayCurrency: 'INR'    -- 👈 Mandatory parameter
                 )                    as stock on  stock.Product           = a.Product
                                               and stock.ValuationAreaType = '1'
    left outer join zmm_LATEST_POSTDATE as md
      on md.Material = stock.Product
     and md.Plant = stock.Plant
     and md.StorageLocation = stock.StorageLocation
     and md.Batch = stock.Batch                                  
  //            inner join I_StockQuantityCurrentValue_2 as stock
  //                               on stock.Product = a.Product
  //                               and stock.ValuationAreaType = '1'

{
  key a.Product,
  key stock.Plant           as Plant,
  key stock.StorageLocation as StorageLocation,
      stock.Supplier        as Vendor,
      stock.Batch           as Batch,
      a.ProductGroup,
      b.ProductDescription,
      d.ProductGroupName
       // --- Aging Buckets ---
  // Bucket: 0 - 30 days
  /* 0 - 30 days => LastPostingDate >= P_D30 */
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate >= $parameters.P_D30
//      then stock.MatlWrhsStkQtyInMatlBaseUnit
//    else 0
//  end as Qty_0_30,
//  
//  case
//    when md.LastPostingDate >= add_days( current_date, -30 )
//      then stock.StockValueInDisplayCurrency
//    else 0
//  end as Value_0_30,
//
////  case
////    when md.LastPostingDate is not null
////     and md.LastPostingDate >= add_days( $session.system_date, -30 )
////      then stock.StockValueInDisplayCurrency
////    else 0
////  end as Value_0_30,
//
//  // Bucket: 31 - 60 days
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -30 )
//     and md.LastPostingDate >= add_days( $session.system_date, -60 )
//      then stock.MatlWrhsStkQtyInMatlBaseUnit
//    else 0
//  end as Qty_31_60,
//
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -30 )
//     and md.LastPostingDate >= add_days( $session.system_date, -60 )
//      then stock.StockValueInDisplayCurrency
//    else 0
//  end as Value_31_60,
//
//  // Bucket: 61 - 90 days
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -60 )
//     and md.LastPostingDate >= add_days( $session.system_date, -90 )
//      then stock.MatlWrhsStkQtyInMatlBaseUnit
//    else 0
//  end as Qty_61_90,
//
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -60 )
//     and md.LastPostingDate >= add_days( $session.system_date, -90 )
//      then stock.StockValueInDisplayCurrency
//    else 0
//  end as Value_61_90,
//
//  // Bucket: 91 - 120 days
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -90 )
//     and md.LastPostingDate >= add_days( $session.system_date, -120 )
//      then stock.MatlWrhsStkQtyInMatlBaseUnit
//    else 0
//  end as Qty_91_120,
//
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -90 )
//     and md.LastPostingDate >= add_days( $session.system_date, -120 )
//      then stock.StockValueInDisplayCurrency
//    else 0
//  end as Value_91_120,
//
//  // Bucket: 121 - 180 days
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -120 )
//     and md.LastPostingDate >= add_days( $session.system_date, -180 )
//      then stock.MatlWrhsStkQtyInMatlBaseUnit
//    else 0
//  end as Qty_121_180,
//
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -120 )
//     and md.LastPostingDate >= add_days( $session.system_date, -180 )
//      then stock.StockValueInDisplayCurrency
//    else 0
//  end as Value_121_180,
//
//  // Bucket: 181 - 360 days
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -180 )
//     and md.LastPostingDate >= add_days( $session.system_date, -360 )
//      then stock.MatlWrhsStkQtyInMatlBaseUnit
//    else 0
//  end as Qty_181_360,
//
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -180 )
//     and md.LastPostingDate >= add_days( $session.system_date, -360 )
//      then stock.StockValueInDisplayCurrency
//    else 0
//  end as Value_181_360,
//
//  // Bucket: 361 - 730 days
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -360 )
//     and md.LastPostingDate >= add_days( $session.system_date, -730 )
//      then stock.MatlWrhsStkQtyInMatlBaseUnit
//    else 0
//  end as Qty_361_730,
//
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate <  add_days( $session.system_date, -360 )
//     and md.LastPostingDate >= add_days( $session.system_date, -730 )
//      then stock.StockValueInDisplayCurrency
//    else 0
//  end as Value_361_730,
//
//  // Bucket: Over 730 days
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate < add_days( $session.system_date, -730 )
//      then stock.MatlWrhsStkQtyInMatlBaseUnit
//    else 0
//  end as Qty_Over_730,
//
//  case
//    when md.LastPostingDate is not null
//     and md.LastPostingDate < add_days( $session.system_date, -730 )
//      then stock.StockValueInDisplayCurrency
//    else 0
//  end as Value_Over_730,

  // Totals as provided by stock
//  stock.MatlWrhsStkQtyInMatlBaseUnit as InventoryQuantity,
//  stock.StockValueInDisplayCurrency   as InventoryAmount
}
