using { CustomerSalesorder as my } from '../db/schema.cds';

@path : '/service/CustomerSalesorderService'
service CustomerSalesorderService
{
    @cds.redirection.target
    @readonly
    entity Mappingcustomers as
        projection on my.Mappingcustomers;
}

annotate CustomerSalesorderService with @requires :
[
    'authenticated-user'
];
