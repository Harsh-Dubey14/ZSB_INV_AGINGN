@ObjectModel: {
query: {
   implementedBy: 'ABAP:ZCL_INV_AGING'
}
}
@UI:{
    headerInfo:{
    typeName: 'Inventory Aging Report',
    typeNamePlural: 'Inventory Aging Report' }
       
    }
define custom  entity ZC_inv_ageing 
{
    
   @UI.facet  : [{ id : 'Material',
                purpose: #STANDARD,
                type: #IDENTIFICATION_REFERENCE,
                label: 'Material',
                position: 10 }
                 ]  
                 

 @UI.selectionField    : [{ position: 10 }]
 @UI.lineItem :  [{label: 'Material', position: 10 ,importance: #HIGH }]
 @UI.identification: [{ position: 10 }]
key Material : matnr; // Material

 @UI.selectionField    : [{ position: 20 }]
 @UI.lineItem :  [{label: 'Plant', position: 20 ,importance: #HIGH }]
 @UI.identification: [{ position: 20 }]
key Plant : abap.char(4); // Plant

 @UI.selectionField    : [{ position: 30 }]
 @UI.lineItem :  [{label: 'Storage Loacation', position: 30 ,importance: #HIGH }]
 @UI.identification: [{ position: 30 }]
key StorLocation : abap.char(4); // Storage location

 @UI.selectionField    : [{ position: 40 }]
 @UI.lineItem :  [{label: 'Batch', position: 40 ,importance: #HIGH }]
 @UI.identification: [{ position: 40 }]
key Batch : abap.char(10); // Batch

//@UI: {
//    identification: [{ position: 20 }],
//    selectionField: [{ position: 20 }],
//    lineItem: [{ position: 20 }]
//}
 @UI.selectionField    : [{ position: 50 }]
 @UI.lineItem :  [{label: 'Material group', position: 50 ,importance: #HIGH }]
 @UI.identification: [{ position: 50 }]
MaterialGroup : matkl; // Material group

//@UI: {
//    identification: [{ position: 30 }],
//    selectionField: [{ position: 30 }],
//    lineItem: [{ position: 30 }]
//}
//@EndUserText.label: 'Material Description'
 @UI.selectionField    : [{ position: 60 }]
 @UI.lineItem :  [{label: 'Material Description', position: 60 ,importance: #HIGH }]
 @UI.identification: [{ position: 60 }]
MaterialDescription : abap.char(40); // Material description


// @UI.selectionField    : [{ position: 70 }]
// @UI.lineItem :  [{label: 'Vendor', position: 70 ,importance: #HIGH }]
// @UI.identification: [{ position: 70 }]
//Vendor : lifnr; // Vendor



@UI.lineItem: [{ position: 80 }]
@EndUserText.label: '0-30 days'
Days_0_30 : abap.dec(23,2);

@UI.lineItem: [{ position: 90 }]
@EndUserText.label: '31-60 days'
Days_31_60 : abap.dec(23,2);

@UI.lineItem: [{ position: 100 }]
@EndUserText.label: '61-90 days'
Days_61_90 : abap.dec(23,2);

@UI.lineItem: [{ position: 110 }]
@EndUserText.label: '91-120 days'
Days_91_120 : abap.dec(23,2);

@UI.lineItem: [{ position: 120 }]
@EndUserText.label: '121-180 days'
Days_121_180 : abap.dec(23,2);

@UI.lineItem: [{ position: 130 }]
@EndUserText.label: '181-360 days'
Days_181_360 : abap.dec(23,2);

@UI.lineItem: [{ position: 140 }]
@EndUserText.label: '361-730 days'
Days_361_730 : abap.dec(23,2);

@UI.lineItem: [{ position: 150 }]
@EndUserText.label: 'Over 730 days'
Days_Over_730 : abap.dec(23,2);

@UI.lineItem: [{ position: 160 }]
@EndUserText.label: 'Inventory Quantity'
InventoryQuantity : abap.dec(23,3);

 @UI.lineItem :  [{label: 'Currency', position: 170 ,importance: #HIGH }]
 @UI.identification: [{ label: 'Currency', position: 170 }]
 @UI.hidden: true
 currency   : waers;
      
@UI.lineItem: [{ position: 180 }]
@EndUserText.label: 'Inventory Amount'
@Semantics.amount.currencyCode : 'currency'
InventoryAmount : abap.curr(23,2);

@UI.lineItem: [{ position: 190 }]
@EndUserText.label: 'UOM'
//@Semantics.amount.currencyCode : 'currency'
uom : meins;

 @UI.selectionField    : [{ position: 80 }]
@UI.lineItem: [{ position: 200 }]
@EndUserText.label: 'Company Code'
//@Semantics.amount.currencyCode : 'currency'
//@UI.identification: [{ position: 80 }]
bukrs : abap.char(4);

@UI.lineItem: [{ position: 210 }]
@UI.selectionField    : [{ position: 90 }]
@EndUserText.label: 'To Date'
//@Consumption.filter.mandatory: true
todate : abap.dats(8);

@UI.lineItem: [{ position: 220 }]
@EndUserText.label: 'MATERIAL GROUP NAME'
//@Semantics.amount.currencyCode : 'currency'
ProductGroupName : wgbez;

@UI.lineItem: [{ position: 230 }]
@EndUserText.label: 'MOVEMENT TYPE '
//@Semantics.amount.currencyCode : 'currency'
@UI.hidden: true
MVMT : bwart;


}

//        @UI                : { 
//        identification   : [{ position: 10 }],
//        selectionField   : [{ position: 10 }], 
//        lineItem           : [{ position: 10 }] }
//  key PRODUCT             : abap.char(10); //ledger;
  
