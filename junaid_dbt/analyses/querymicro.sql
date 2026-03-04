select 
{{  multiply(10,5)}}  as test_col




--for snapshot is used for slowly changing dimensions and we shoud 
--create a seprate source for snapshots
--reason is when we have source and some item record change
--then from source we can create the logic to get the only updated records

