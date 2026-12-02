/* qtr1_2007 is not in the repo: sample rows are supplied inline instead */
libname testLib ".";

data testLib.qtr1_2007;
input Order_ID Order_Type Customer_ID order_date delivery_date;
format order_date delivery_date date9.;
datalines;
1230000001 2 1001 21003 21005
1230000002 3 1002 21006 21009
1230000003 1 1003 21009 21013
1230000004 2 1004 21012 21017
1230000005 3 1005 21015 21017
1230000006 1 1006 21018 21019
1230000007 2 1007 21021 21023
1230000008 3 1008 21024 21027
1230000009 1 1009 21027 21031
1230000010 2 1010 21030 21035
1230000011 3 1011 21033 21035
1230000012 1 1012 21036 21037
1230000013 2 1013 21039 21041
1230000014 3 1014 21042 21045
1230000015 1 1015 21045 21049
1230000016 2 1016 21048 21053
1230000017 3 1017 21051 21053
1230000018 1 1018 21054 21055
1230000019 2 1019 21057 21059
1230000020 3 1020 21060 21063
1230000021 1 1021 21063 21067
1230000022 2 1022 21066 21071
1230000023 3 1023 21069 21071
1230000024 1 1024 21072 21073
;
run;

proc print data = testLib.qtr1_2007;
run;

proc sql;
create table deliveries as
select Order_ID, Order_Type, Customer_ID, (delivery_date - order_date) as delivery_time
from testLib.qtr1_2007
where Order_Type eq 1 or Order_Type eq 3
;
quit;

proc means data = deliveries;
var delivery_time;

run;

proc print data= deliveries;
where delivery_time > 2.5;
run;

proc means data = deliveries;
class Order_Type;
var delivery_time;
run;

proc ttest data = deliveries;
class Order_Type;
var delivery_time;
run;

proc ttest data = deliveries h0=3;
var delivery_time;
run;
