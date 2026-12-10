libname data ".";
data data.retail_1;
  length Customer_ID $10 Customer_Name $30 City $20 State $20 Country $20;
  input Customer_ID $ Customer_Name &  City $ State $ Country $ Amount Date :date9. Quantity;
  format Date date9.;
  datalines;
BP-11050  Barry Pond  Austin  Texas  USA  1200 10DEC2021 3
BP-11050  Barry Pond  Austin  Texas  USA  900 05DEC2021 2
BP-11050  Barry Pond  Austin  Texas  USA  1500 28NOV2021 4
BP-11050  Barry Pond  Austin  Texas  USA  1700 20NOV2021 5
BP-11050  Barry Pond  Austin  Texas  USA  2100 02NOV2021 6
AB-10015  Aaron Bergman  Dallas  Texas  USA  300 09DEC2021 1
;
run;

%let CURR_DAY=10DEC2021;
%let Customer_ID=BP-11050;



%MACRO RETAIL(CURR_DAY,Customer_ID);
%let WEEK= "&CURR_DAY"D - 7;
%let MONTH= "&CURR_DAY"D - 30;
%let YEAR= "&CURR_DAY"D - 365;

/*for one day discount*/
title "Customer Discount for Current day";
proc sql;
select  distinct Customer_ID,Customer_Name,Date
,sum(Amount) as Agg_Amt
from data.retail_1
where Date = "&CURR_DAY"d
and Customer_ID = "&Customer_ID" 
group by Customer_ID
having Agg_Amt >= 1000;
quit;
title;



/*for week*/
title "Customer Discount for current week";
proc sql;
select  distinct Customer_ID,Customer_Name
,sum(Amount) as Agg_Amt
from data.retail_1
where Date between &WEEK AND  "&CURR_DAY"d  
and Customer_ID = "&Customer_ID" 
group by Customer_ID
having Agg_Amt >= 2000;
quit;
title;

/*for one month*/
title "Customer Discount for Current month";
proc sql;
select  distinct Customer_ID,Customer_Name
,sum(Amount) as Agg_Amt
from data.retail_1
where Date between &MONTH AND  "&CURR_DAY"d  
and Customer_ID = "&Customer_ID" 
group by Customer_ID
having Agg_Amt >= 5000;
quit;
title;


/*for one month and count*/
title "Customer Discount for Current month and permanent customer";
proc sql;
select  distinct Customer_ID,Customer_Name
, COUNT(Amount) AS MONTH_CNT
,sum(Amount) as Agg_Amt
from data.retail_1
where Date between &MONTH AND "&CURR_DAY"d  
and Customer_ID = "&Customer_ID" 
group by Customer_ID
having Agg_Amt >= 5000
AND MONTH_CNT >= 4;
quit;
title;


/*for one year*/
title "Customer Discount for Current year";
proc sql;
select  distinct Customer_ID,Customer_Name
,sum(Amount) as Agg_Amt
from data.retail_1
where Date between &YEAR AND  "&CURR_DAY"d 
and Customer_ID = "&Customer_ID" 
group by Customer_ID
having Agg_Amt >= 8000;
quit;
title;

/*for one year and count*/
title "Customer Discount for Current year and permanent customer";
proc sql;
select  distinct Customer_ID,Customer_Name
, COUNT(Amount) AS YEAR_CNT
,sum(Amount) as Agg_Amt
from data.retail_1
where Date between &YEAR AND  "&CURR_DAY"d
and Customer_ID = "&Customer_ID"
group by Customer_ID
having Agg_Amt >= 8000
AND YEAR_CNT >= 6;
quit;
title;

%MEND RETAIL;

%RETAIL(CURR_DAY=&CURR_DAY,
Customer_ID =&Customer_ID);